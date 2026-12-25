#if Licensing && Shop
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Licensing
    import Licensing_Shop
    import Stripe
    import Stripe_Licensing
    import Stripe_Test_Support
    import Synchronization
    import Testing
    import Time

    @Suite(.timeLimit(.minutes(1))) struct `Licensing.Shop.Purchases Tests` {
        static let secret = "whsec_invented"

        static func session(
            _ id: Stripe.Checkout.Session.ID = "cs_test_1",
            payment: Stripe.Checkout.Session.Paid = .paid,
            status: Stripe.Checkout.Session.Status = .complete,
            intent: Stripe.Identifier<Stripe.Payment.Intent> = "pi_1",
            email: Stripe.Contact = "buyer@example.com"
        ) -> Stripe.Checkout.Session {
            .init(
                id: id,
                created: 1_800_000_000,
                livemode: .test,
                mode: .payment,
                status: status,
                url: nil,
                metadata: [:],
                payment: payment,
                link: .id("plink_1"),
                intent: .id(intent),
                details: .init(email: email)
            )
        }

        static func purchases(_ stripe: Stripe.API) -> Licensing.Shop.Purchases {
            .stripe(stripe, secret: secret)
        }

        static func delivery(_ body: String, signedWith secret: String = secret, at moment: Int64 = 1_800_000_000) -> Licensing.Checkout.Delivery {
            let bytes = Array(body.utf8)
            return .init(
                body: bytes,
                signature: Stripe.Webhook.Signature(of: bytes, stamp: String(moment), secret: secret).description,
                moment: .init(secondsSinceUnixEpoch: moment)
            )
        }

        static func event(_ type: String, livemode: Bool = false, object: String) -> String {
            #"{"id":"evt_1","type":"\#(type)","created":1800000000,"livemode":\#(livemode),"data":{"object":\#(object)}}"#
        }

        static func object(livemode: Bool = false) -> String {
            #"{"id":"cs_test_1","object":"checkout.session","created":1800000000,"livemode":\#(livemode),"mode":"payment","status":"complete","payment_status":"paid","payment_link":"plink_1","customer_details":{"email":"buyer@example.com"},"metadata":{}}"#
        }

        @Test func `a completed or later paid session is a purchase of its mode, offered by its payment link`() async throws {
            let purchases = Self.purchases(.holding([]))
            for type in ["checkout.session.completed", "checkout.session.async_payment_succeeded"] {
                let event = try await purchases.read(delivery: Self.delivery(Self.event(type, object: Self.object())))
                guard case .bought(let purchase) = event else {
                    Issue.record("\(event)")
                    continue
                }
                #expect(purchase.id == "cs_test_1")
                #expect(purchase.mode == .test)
                #expect(purchase.payment == .paid)
                #expect(purchase.offer == "plink_1")
                #expect(purchase.email?.written == "buyer@example.com")
                #expect(purchase.refunded == nil)
                #expect(purchase.paid)
            }
        }

        @Test func `a refund or a dispute returns, another event is other, each in the event's mode`() async throws {
            let purchases = Self.purchases(.holding([]))
            for type in ["charge.refunded", "charge.dispute.created"] {
                let event = try await purchases.read(delivery: Self.delivery(Self.event(type, livemode: true, object: #"{"id":"ch_1"}"#)))
                #expect(event == .returned(.live))
            }
            let event = try await purchases.read(delivery: Self.delivery(Self.event("invoice.paid", object: #"{"id":"in_1"}"#)))
            #expect(event == .other(.test))
        }

        @Test func `a delivery the secret did not sign, or signed long ago, is forged, and a session of another mode is malformed`() async {
            let purchases = Self.purchases(.holding([]))
            let body = Self.event("checkout.session.completed", object: Self.object())
            await #expect(throws: Licensing.Checkout.Failure.forged) {
                try await purchases.read(delivery: Self.delivery(body, signedWith: "whsec_other"))
            }
            await #expect(throws: Licensing.Checkout.Failure.forged) {
                try await purchases.read(delivery: .init(body: Array(body.utf8), signature: nil, moment: .init(secondsSinceUnixEpoch: 1_800_000_000)))
            }
            let signed = Self.delivery(body)
            let late = Licensing.Checkout.Delivery(body: signed.body, signature: signed.signature, moment: .init(secondsSinceUnixEpoch: 1_800_000_301))
            await #expect(throws: Licensing.Checkout.Failure.forged) { try await purchases.read(delivery: late) }
            await #expect(throws: Licensing.Checkout.Failure.malformed) {
                try await purchases.read(delivery: Self.delivery(Self.event("checkout.session.completed", object: Self.object(livemode: true))))
            }
        }

        @Test func `a session Stripe does not know is no purchase, and another refusal keeps Stripe's status`() async throws {
            #expect(try await Self.purchases(.holding([])).find(id: "cs_test_9") == nil)

            let down = Self.purchases(Stripe.API(sending: { _ in HTTP.Router.Response(status: .internalServerError) }))
            await #expect(throws: Licensing.Checkout.Failure.unavailable(500)) { try await down.find(id: "cs_test_9") }
            await #expect(throws: Licensing.Checkout.Failure.unavailable(500)) { try await down.all() }
            await #expect(throws: Licensing.Checkout.Failure.unavailable(500)) { try await down.mailed(id: "cs_test_9") }
        }

        @Test func `paid, waiting and lapsed follow the session's status and payment`() async throws {
            let sessions = [
                Self.session("cs_test_1"), Self.session("cs_test_2", payment: .waived), Self.session("cs_test_3", payment: .unpaid),
                Self.session("cs_test_4", payment: .unpaid, status: .open), Self.session("cs_test_5", payment: .unpaid, status: .expired),
            ]
            let purchases = Self.purchases(.holding(sessions))
            var found: [Licensing.Shop.Purchase.Payment] = []
            for session in sessions {
                found.append(try #require(try await purchases.find(id: session.id.description)).payment)
            }
            #expect(found == [.paid, .paid, .waiting, .waiting, .lapsed])
        }

        @Test func `a purchase carries the customer's email and whether its charge was refunded or disputed`() async throws {
            let charges: [(refunded: Bool, disputed: Bool, returned: Bool)] = [
                (false, false, false), (true, false, true), (false, true, true),
            ]
            for charge in charges {
                var session = Self.session()
                session.intent = .object(
                    .init(id: "pi_1", latestCharge: .object(.init(id: "ch_1", refunded: charge.refunded, disputed: charge.disputed)))
                )
                let purchase = try #require(try await Self.purchases(.holding([session])).find(id: "cs_test_1"))

                #expect(purchase.email?.written == "buyer@example.com")
                #expect(purchase.refunded == charge.returned)
            }
        }

        @Test func `the purchases of a buyer are the complete sessions under that address, and all of them are the complete ones`() async throws {
            let purchases = Self.purchases(
                .holding([
                    Self.session("cs_test_1"), Self.session("cs_test_2", email: "other@example.com"),
                    Self.session("cs_test_3", status: .expired),
                ])
            )
            #expect(try await purchases.bought(email: Licensing.Email("buyer@example.com")).map(\.id) == ["cs_test_1"])
            #expect(try await purchases.all().map(\.id) == ["cs_test_1", "cs_test_2"])
        }

        @Test func `the refunded purchases are those of a whole refund that succeeded and those of a dispute`() async throws {
            let stripe = Stripe.API.holding(
                [
                    Self.session("cs_test_1", intent: "pi_1"), Self.session("cs_test_2", intent: "pi_2"),
                    Self.session("cs_test_3", intent: "pi_3"), Self.session("cs_test_4", intent: "pi_4"),
                ],
                refunds: [
                    .init(id: "re_1", status: .succeeded, paymentIntent: .id("pi_1"), charge: .object(.init(id: "ch_1", refunded: true, disputed: false))),
                    .init(id: "re_2", status: .succeeded, paymentIntent: .id("pi_2"), charge: .object(.init(id: "ch_2", refunded: false, disputed: false))),
                    .init(id: "re_3", status: .pending, paymentIntent: .id("pi_3"), charge: .object(.init(id: "ch_3", refunded: true, disputed: false))),
                ],
                disputes: [.init(id: "dp_1", paymentIntent: .id("pi_4"))]
            )

            #expect(try await Self.purchases(stripe).refunded() == ["cs_test_1", "cs_test_4"])
        }

        @Test func `an emailed licence is marked license_sent on the session, asking with the acacia version`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await.
            let asked = Mutex<[HTTP.Router.Request]>([])
            var marked = Self.session()
            marked.metadata = ["license_sent": "true"]
            let fake = Stripe.API.served(.holding([marked]))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let purchases = Licensing.Shop.Purchases.stripe(key: "sk_test_invented", secret: Self.secret, over: network)

            #expect(try await purchases.mailed(id: "cs_test_1"))
            try await purchases.mark(id: "cs_test_1")
            let requests = asked.withLock { $0 }
            #expect(requests.map { $0.headers[Stripe.Version.field].first?.text } == ["2024-11-20.acacia", "2024-11-20.acacia"])
            #expect(requests.last?.content.map { String(decoding: $0.map(\.underlying), as: UTF8.self) } == "metadata%5Blicense_sent%5D=true")
            #expect(try await Self.purchases(.holding([Self.session()])).mailed(id: "cs_test_1") == false)
        }
    }
#endif
