import Email
import HTTP
import HTTP_Router
import IETF_RFC_3986
import ISO_3166_2
import JSON
import Stripe
import Stripe_Test_Support
import Testing

extension Stripe.API.Test.Unit {
    @Test
    func `a payment method is retrieved by a GET on its own path`() throws {
        let call = Stripe.API.Call.payment(.methods(.retrieve(id: "pm_1")))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v1/payment_methods/pm_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a payment method is attached with a POST of the customer to its own path`() throws {
        let call = Stripe.API.Call.payment(.methods(.attach(id: "pm_1", .init(customer: "cus_1"))))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/payment_methods/pm_1/attach")
        #expect(text(request.content) == "customer=cus_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `the cards of a customer are a GET under the customer with the type and the page as the query`() throws {
        let call = Stripe.API.Call.payment(.methods(.list(customer: "cus_1", .init(limit: 3, startingAfter: "pm_1"))))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v1/customers/cus_1/payment_methods?type=card&limit=3&starting_after=pm_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a payment method as Stripe documents it is read with the brand, last four digits and expiry of its card`() throws {
        let body = """
            {"id":"pm_1Q0PsIJvEswIDl0MpqL0rXjD","object":"payment_method","allow_redisplay":"unspecified",\
            "billing_details":{"address":{"city":null,"country":null,"line1":null,"line2":null,"postal_code":null,"state":null},\
            "email":null,"name":null,"phone":null},"card":{"brand":"visa","checks":{"address_line1_check":null,\
            "address_postal_code_check":null,"cvc_check":"pass"},"country":"US","display_brand":"visa","exp_month":8,"exp_year":2026,\
            "fingerprint":"Xt5EWLLDS7FJjR1c","funding":"credit","generated_from":null,"last4":"4242",\
            "networks":{"available":["visa"],"preferred":null},"three_d_secure_usage":{"supported":true},"wallet":null},\
            "created":1726683814,"customer":"cus_1","livemode":false,"metadata":{},"type":"card"}
            """
        let method = try Stripe.Payment.Method.coder.parse(body)

        #expect(method.id == "pm_1Q0PsIJvEswIDl0MpqL0rXjD")
        #expect(try method.card == .init(brand: .visa, last4: "4242", month: 8, year: 2_026, country: ISO.`3166`.`2`.Territory("US")))
        #expect(method.customer == "cus_1")
    }

    @Test
    func `a payment intent is created with a form of what Stripe documents and the key as a header`() throws {
        let create = Stripe.Payment.Intent.Create(
            amount: 2_000,
            currency: .init(.eur),
            customer: "cus_1",
            description: "Gift",
            metadata: ["gift": "true"],
            receiptEmail: try Email.Address("a@example.com"),
            method: "pm_1",
            statementDescriptorSuffix: "GIFT",
            confirm: true,
            types: [.card]
        )
        let call = Stripe.API.Call.payment(.intents(.create(create, key: "gift-7")))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/payment_intents")
        #expect(
            text(request.content)
                == "amount=2000&currency=eur&customer=cus_1&description=Gift&metadata%5Bgift%5D=true&receipt_email=a%40example.com"
                + "&payment_method=pm_1&statement_descriptor_suffix=GIFT&confirm=true&payment_method_types%5B0%5D=card"
        )
        #expect(request.headers[Stripe.Idempotency.Key.field].first?.text == "gift-7")
        #expect(try Stripe.API.Laws.reads(call))
        #expect(try Stripe.API.Laws.reads(.payment(.intents(.create(.init(amount: 1, currency: .init(.eur)), key: nil)))))
    }

    @Test
    func `a payment intent is retrieved by a GET on its own path`() throws {
        let call = Stripe.API.Call.payment(.intents(.retrieve(id: "pi_1", expand: [])))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v1/payment_intents/pi_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a payment intent is confirmed with a POST of the payment method to its confirm path`() throws {
        let call = Stripe.API.Call.payment(.intents(.confirm(id: "pi_1", .init(method: "pm_1"))))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/payment_intents/pi_1/confirm")
        #expect(text(request.content) == "payment_method=pm_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a payment intent as Stripe documents it is read with its status, client secret, amount and currency`() throws {
        let body = """
            {"id":"pi_3MtwBwLkdIwHu7ix28a3tqPa","object":"payment_intent","amount":2000,"amount_capturable":0,\
            "amount_details":{"tip":{}},"amount_received":0,"application":null,"application_fee_amount":null,\
            "automatic_payment_methods":{"enabled":true},"canceled_at":null,"cancellation_reason":null,"capture_method":"automatic",\
            "client_secret":"pi_3MtwBwLkdIwHu7ix28a3tqPa_secret_YrKJUKribcBjcG8HVhfZluoGH","confirmation_method":"automatic",\
            "created":1680800504,"currency":"usd","customer":"cus_1","description":"Gift","last_payment_error":null,\
            "latest_charge":null,"livemode":false,"metadata":{"gift":"true"},"next_action":null,"on_behalf_of":null,\
            "payment_method":"pm_1","payment_method_types":["card","link"],"processing":null,"receipt_email":"a@example.com",\
            "review":null,"setup_future_usage":null,"shipping":null,"source":null,"statement_descriptor":null,\
            "statement_descriptor_suffix":"GIFT","status":"requires_action","transfer_data":null,"transfer_group":null}
            """
        let intent = try Stripe.Payment.Intent.coder.parse(body)

        #expect(intent.id == "pi_3MtwBwLkdIwHu7ix28a3tqPa")
        #expect(intent.status == .needsAction)
        #expect(intent.clientSecret == "pi_3MtwBwLkdIwHu7ix28a3tqPa_secret_YrKJUKribcBjcG8HVhfZluoGH")
        #expect(intent.amount == 2_000)
        #expect(intent.currency?.code == .usd)
        #expect(intent.customer?.id == "cus_1")
        #expect(intent.method?.id == "pm_1")
        #expect(intent.receiptEmail == "a@example.com")
        #expect(intent.statementDescriptorSuffix == "GIFT")
        #expect(intent.metadata == ["gift": "true"])
        #expect(intent.latestCharge == nil)
    }
}

extension Stripe.API.Test.Integration {
    @Test(.timeLimit(.minutes(1)))
    func `the served fake attaches a card, lists the cards of a customer and refuses a method it does not hold`() async throws {
        let card = Stripe.Payment.Method.Card(brand: .visa, last4: "4242", month: 8, year: 2_026)
        let methods = [
            Stripe.Payment.Method(id: "pm_1", card: card, customer: "cus_1"),
            Stripe.Payment.Method(id: "pm_2", card: card),
            Stripe.Payment.Method(id: "pm_3", card: card, customer: "cus_1"),
        ]
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([], methods: methods)))

        #expect(try await stripe.payment.methods.retrieve(id: "pm_2") == methods[1])
        #expect(try await stripe.payment.methods.attach(id: "pm_2", .init(customer: "cus_1")).customer == "cus_1")
        let first = try await stripe.payment.methods.list(customer: "cus_1", .init(limit: 1))
        let second = try await stripe.payment.methods.list(customer: "cus_1", .init(limit: 1, startingAfter: "pm_1"))
        #expect(first == Stripe.List(data: [methods[0]], hasMore: true))
        #expect(second == Stripe.List(data: [methods[2]], hasMore: false))
        #expect(first.next(after: .init(limit: 1)) == .init(limit: 1, startingAfter: "pm_1"))
        await #expect(throws: Stripe.Failure.refused(.missing("pm_9", kind: "payment method"), .notFound)) {
            try await stripe.payment.methods.retrieve(id: "pm_9")
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `the served fake creates, retrieves and confirms a payment intent`() async throws {
        let held = Stripe.Payment.Intent(id: "pi_1", status: .needsConfirmation, amount: 500, currency: .init(.eur))
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([], intents: [held])))

        let created = try await stripe.payment.intents.create(
            .init(amount: 2_000, currency: .init(.eur), customer: "cus_1", method: "pm_1", confirm: true),
            key: "k1"
        )
        #expect(created.id == "pi_test_k1")
        #expect(created.status == .succeeded)
        #expect(created.amount == 2_000)
        #expect(created.clientSecret == "pi_test_k1_secret_test")
        #expect(try await stripe.payment.intents.create(.init(amount: 2_000, currency: .init(.eur)), key: nil).status == .needsMethod)
        #expect(try await stripe.payment.intents.retrieve(id: "pi_1", expand: []) == held)
        #expect(try await stripe.payment.intents.confirm(id: "pi_1", .init(method: "pm_1")).status == .succeeded)
        await #expect(throws: Stripe.Failure.self) { try await stripe.payment.intents.confirm(id: "pi_1", .init()) }
        await #expect(throws: Stripe.Failure.self) {
            try await stripe.payment.intents.create(.init(amount: 0, currency: .init(.eur)), key: nil)
        }
    }
}
