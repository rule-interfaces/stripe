import Cardinal
import HTTP
import HTTP_Router
import JSON
import Stripe
import Stripe_Test_Support
import Testing

extension Stripe.API.Test.Unit {
    @Test
    func `a discount is read as the discount built from its id, start and end`() throws {
        let recorded = #"{"id":"di_1","object":"discount","start":1800000000,"end":1802592000}"#

        #expect(try Stripe.Discount.coder.parse(recorded) == Stripe.Discount(id: "di_1", start: 1_800_000_000, end: 1_802_592_000))
    }

    @Test
    func `a subscription is created with a form of its items, discounts and behaviour and the key as a header`() throws {
        let create = Stripe.Subscription.Create(
            customer: "cus_1",
            items: [.init(price: "price_seat", quantity: 3)],
            discounts: [.init(coupon: "co_1")],
            defaultPaymentMethod: "pm_1",
            metadata: ["team": "7"],
            payment: .wait
        )
        let call = Stripe.API.Call.subscriptions(.create(create, key: "team-7"))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/subscriptions")
        #expect(
            text(request.content)
                == "customer=cus_1&items%5B0%5D%5Bprice%5D=price_seat&items%5B0%5D%5Bquantity%5D=3&discounts%5B0%5D%5Bcoupon%5D=co_1"
                + "&default_payment_method=pm_1&metadata%5Bteam%5D=7&payment_behavior=default_incomplete"
                + "&expand%5B0%5D=latest_invoice.confirmation_secret"
        )
        #expect(request.headers[Stripe.Idempotency.Key.field].first?.text == "team-7")
        #expect(try Stripe.API.Laws.reads(call))
        #expect(try Stripe.API.Laws.reads(.subscriptions(.create(.init(customer: "cus_1", items: [.init(price: "price_1")], expand: []), key: nil))))
    }

    @Test
    func `a subscription is updated with items kept, deleted and added by a POST to its own path`() throws {
        let update = Stripe.Subscription.Update(
            items: [.kept("si_1", quantity: 5), .deleted("si_2"), .added("price_seat", quantity: 2)],
            proration: .invoice,
            payment: .allow,
            willCancel: false,
            discounts: [.init(promotionCode: "promo_1")]
        )
        let call = Stripe.API.Call.subscriptions(.update(id: "sub_1", update))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/subscriptions/sub_1")
        #expect(
            text(request.content)
                == "items%5B0%5D%5Bid%5D=si_1&items%5B0%5D%5Bquantity%5D=5&items%5B1%5D%5Bid%5D=si_2&items%5B1%5D%5Bdeleted%5D=true"
                + "&items%5B2%5D%5Bprice%5D=price_seat&items%5B2%5D%5Bquantity%5D=2&proration_behavior=always_invoice"
                + "&payment_behavior=allow_incomplete&cancel_at_period_end=false&discounts%5B0%5D%5Bpromotion_code%5D=promo_1"
        )
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a subscription is cancelled now by a DELETE on its own path`() throws {
        let call = Stripe.API.Call.subscriptions(.cancel(id: "sub_1"))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .delete)
        #expect(request.target.reference == "/v1/subscriptions/sub_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a subscription as Stripe 2025-03-31 answers it is read with its items, period end, discounts and latest invoice`() throws {
        let body = """
            {"id":"sub_1R3","object":"subscription","billing_cycle_anchor":1743465600,"cancel_at":null,"cancel_at_period_end":true,\
            "collection_method":"charge_automatically","created":1743465600,"currency":"eur","customer":"cus_1",\
            "default_payment_method":"pm_1","discounts":["di_1"],"items":{"object":"list","data":[\
            {"id":"si_1","object":"subscription_item","created":1743465601,"current_period_end":1746057600,\
            "current_period_start":1743465600,"discounts":[],"metadata":{},"price":{"id":"price_seat","object":"price",\
            "active":true,"billing_scheme":"per_unit","created":1743000000,"currency":"eur","livemode":false,\
            "lookup_key":"seat_monthly","metadata":{},"nickname":null,"product":"prod_1","recurring":{"interval":"month",\
            "interval_count":1,"meter":null,"usage_type":"licensed"},"type":"recurring","unit_amount":1200},"quantity":3,\
            "subscription":"sub_1R3"}],"has_more":false,"total_count":1,"url":"/v1/subscription_items?subscription=sub_1R3"},\
            "latest_invoice":{"id":"in_1","object":"invoice","amount_due":3600,"amount_paid":0,"currency":"eur",\
            "status":"open","total":3600,"confirmation_secret":{"client_secret":"pi_1_secret_2","type":"payment_intent"}},\
            "livemode":false,"metadata":{"team":"7"},"start_date":1743465600,"status":"incomplete"}
            """
        let subscription = try Stripe.Subscription.coder.parse(body)
        let item = try #require(subscription.items?.data.first)

        #expect(subscription.status == .incomplete)
        #expect(subscription.willCancel == true)
        #expect(subscription.created == 1_743_465_600)
        #expect(subscription.discounts == [.id("di_1")])
        #expect(item.id == "si_1")
        #expect(item.quantity == 3)
        #expect(item.price?.recurring == .init(interval: .month, count: 1))
        #expect(item.price?.unitAmount == 1_200)
        #expect(item.price?.product?.id == "prod_1")
        #expect(subscription.quantity == 3)
        #expect(subscription.periodEnd == 1_746_057_600)
        #expect(subscription.latestInvoice?.object?.confirmationSecret?.clientSecret == "pi_1_secret_2")
        #expect(subscription.latestInvoice?.object?.due == 3_600)
    }
}

extension Stripe.API.Test.Integration {
    @Test(.timeLimit(.minutes(1)))
    func `the served fake creates a subscription of held prices, changes its seats and cancels it`() async throws {
        let seat = Stripe.Price(id: "price_seat", currency: .init(.eur), unitAmount: 1_200, recurring: .init(interval: .month))
        let extra = Stripe.Price(id: "price_extra", currency: .init(.eur), unitAmount: 500, recurring: .init(interval: .month))
        let held = Stripe.Subscription(
            id: "sub_1",
            status: .active,
            items: .init(data: [.init(id: "si_1", price: seat, quantity: 2), .init(id: "si_2", price: extra, quantity: 1)])
        )
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([], subscriptions: [held], prices: [seat, extra])))

        let created = try await stripe.subscriptions.create(
            .init(customer: "cus_1", items: [.init(price: "price_seat", quantity: 4)], payment: .wait),
            key: "k1"
        )
        #expect(created.id == "sub_test_k1")
        #expect(created.status == .incomplete)
        #expect(created.quantity == 4)
        #expect(created.latestInvoice?.object?.confirmationSecret?.clientSecret == "pi_test_secret_test")

        let changed = try await stripe.subscriptions.update(
            id: "sub_1",
            .init(items: [.kept("si_1", quantity: 5), .deleted("si_2")], proration: .invoice, willCancel: true)
        )
        #expect(changed.items?.data.map(\.id) == ["si_1"])
        #expect(changed.quantity == 5)
        #expect(changed.willCancel == true)
        #expect(try await stripe.subscriptions.cancel(id: "sub_1").status == .canceled)
        await #expect(throws: Stripe.Failure.refused(.missing("price_9", kind: "price"), .badRequest)) {
            try await stripe.subscriptions.create(.init(customer: "cus_1", items: [.init(price: "price_9")]), key: nil)
        }
        await #expect(throws: Stripe.Failure.refused(.missing("sub_9", kind: "subscription"), .notFound)) {
            try await stripe.subscriptions.cancel(id: "sub_9")
        }
    }
}
