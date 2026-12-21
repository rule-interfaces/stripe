import Cardinal
import HTTP
import HTTP_Router
import JSON
import Stripe
import Stripe_Test_Support
import Testing

extension Stripe.API.Test.Unit {
    @Test
    func `prices are listed by product and lookup keys as the query`() throws {
        let call = Stripe.API.Call.prices(.list(.init(product: "prod_1", lookupKeys: ["seat_monthly", "seat_yearly"], active: true, limit: 5)))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(
            request.target.reference
                == "/v1/prices?product=prod_1&lookup_keys%5B0%5D=seat_monthly&lookup_keys%5B1%5D=seat_yearly&active=true&limit=5"
        )
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a list of prices as Stripe answers it is read with each price's interval, amount and lookup key`() throws {
        let body = """
            {"object":"list","data":[{"id":"price_seat","object":"price","active":true,"billing_scheme":"per_unit",\
            "created":1743000000,"currency":"eur","custom_unit_amount":null,"livemode":false,"lookup_key":"seat_monthly",\
            "metadata":{},"nickname":"Seat","product":"prod_1","recurring":{"interval":"month","interval_count":1,\
            "meter":null,"usage_type":"licensed"},"tax_behavior":"exclusive","tiers_mode":null,"transform_quantity":null,\
            "type":"recurring","unit_amount":1200,"unit_amount_decimal":"1200"}],"has_more":false,"url":"/v1/prices"}
            """
        let list = try Stripe.List<Stripe.Price>.coder.parse(body)

        #expect(
            list
                == Stripe.List(
                    data: [
                        Stripe.Price(
                            id: "price_seat",
                            active: true,
                            currency: .init(.eur),
                            unitAmount: 1_200,
                            product: .id("prod_1"),
                            lookupKey: "seat_monthly",
                            nickname: "Seat",
                            recurring: .init(interval: .month, intervalCount: 1)
                        )
                    ],
                    hasMore: false
                )
        )
    }

    @Test
    func `invoices are listed by customer, subscription, status and page as the query`() throws {
        let page = Stripe.Invoice.Page(customer: "cus_1", subscription: "sub_1", status: .open, limit: 10, startingAfter: "in_1")
        let call = Stripe.API.Call.invoices(.list(page))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v1/invoices?customer=cus_1&subscription=sub_1&status=open&limit=10&starting_after=in_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `an invoice is retrieved by a GET on its own path with its expansions`() throws {
        let call = Stripe.API.Call.invoices(.retrieve(id: "in_1", expand: [.confirmation]))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v1/invoices/in_1?expand%5B0%5D=confirmation_secret")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `the next invoice is previewed by a POST to create_preview with the change to the subscription`() throws {
        let preview = Stripe.Invoice.Preview(
            customer: "cus_1",
            subscription: "sub_1",
            subscriptionDetails: .init(items: [.kept("si_1", quantity: 6)], prorationBehavior: .create, prorationDate: 1_745_000_000)
        )
        let call = Stripe.API.Call.invoices(.preview(preview))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/invoices/create_preview")
        #expect(
            text(request.content)
                == "customer=cus_1&subscription=sub_1&subscription_details%5Bitems%5D%5B0%5D%5Bid%5D=si_1"
                + "&subscription_details%5Bitems%5D%5B0%5D%5Bquantity%5D=6"
                + "&subscription_details%5Bproration_behavior%5D=create_prorations&subscription_details%5Bproration_date%5D=1745000000"
        )
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `an invoice is paid by a POST of the payment method to its pay path`() throws {
        let call = Stripe.API.Call.invoices(.pay(id: "in_1", .init(paymentMethod: "pm_2", offSession: true)))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/invoices/in_1/pay")
        #expect(text(request.content) == "payment_method=pm_2&off_session=true")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `an invoice as Stripe 2025-03-31 answers it is read with its number, status, totals, period, lines and links`() throws {
        let body = """
            {"id":"in_1R3","object":"invoice","account_country":"NL","amount_due":3600,"amount_overpaid":0,"amount_paid":0,\
            "amount_remaining":3600,"attempt_count":1,"attempted":true,"auto_advance":true,"collection_method":"charge_automatically",\
            "confirmation_secret":null,"created":1743465600,"currency":"eur","customer":"cus_1","discounts":[],\
            "hosted_invoice_url":"https://invoice.stripe.com/i/acct_1/test_1","invoice_pdf":"https://pay.stripe.com/invoice/acct_1/test_1/pdf",\
            "lines":{"object":"list","data":[{"id":"il_1","object":"line_item","amount":3600,"currency":"eur",\
            "description":"3 × Seat (at €12.00 / month)","discountable":true,"discounts":[],"livemode":false,"metadata":{},\
            "parent":{"subscription_item_details":{"subscription":"sub_1R3","subscription_item":"si_1","proration":false},\
            "type":"subscription_item_details"},"period":{"end":1746057600,"start":1743465600},\
            "pricing":{"price_details":{"price":"price_seat","product":"prod_1"},"type":"price_details","unit_amount_decimal":"1200"},\
            "quantity":3}],"has_more":false,"url":"/v1/invoices/in_1R3/lines"},"livemode":false,"number":"ABC-0001",\
            "parent":{"quote_details":null,"subscription_details":{"metadata":{},"subscription":"sub_1R3"},"type":"subscription_details"},\
            "period_end":1743465600,"period_start":1743465600,"status":"open","subtotal":3600,"total":3600,"total_excluding_tax":3600}
            """
        let invoice = try Stripe.Invoice.coder.parse(body)
        let line = try #require(invoice.lines?.data.first)

        #expect(invoice.number == "ABC-0001")
        #expect(invoice.status == .open)
        #expect(invoice.total == 3_600)
        #expect(invoice.amountDue == 3_600)
        #expect(invoice.created == 1_743_465_600)
        #expect(invoice.periodStart == 1_743_465_600)
        #expect(invoice.periodEnd == 1_743_465_600)
        #expect(invoice.customer?.id == "cus_1")
        #expect(invoice.hostedInvoiceURL?.value == "https://invoice.stripe.com/i/acct_1/test_1")
        #expect(invoice.invoicePDF?.value == "https://pay.stripe.com/invoice/acct_1/test_1/pdf")
        #expect(invoice.confirmationSecret == nil)
        #expect(invoice.parent?.subscriptionDetails?.subscription?.id == "sub_1R3")
        #expect(line.amount == 3_600)
        #expect(line.quantity == 3)
        #expect(line.period == .init(start: 1_743_465_600, end: 1_746_057_600))
        #expect(line.pricing?.priceDetails?.price == "price_seat")
    }
}

extension Stripe.API.Test.Integration {
    @Test(.timeLimit(.minutes(1)))
    func `the served fake finds prices by lookup key and pages through them`() async throws {
        let prices = [
            Stripe.Price(id: "price_1", product: .id("prod_1"), lookupKey: "seat_monthly"),
            Stripe.Price(id: "price_2", product: .id("prod_1"), lookupKey: "seat_yearly"),
            Stripe.Price(id: "price_3", product: .id("prod_2"), lookupKey: "other"),
        ]
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([], prices: prices)))

        #expect(try await stripe.prices.list(.init(lookupKeys: ["seat_yearly", "other"])).data.map(\.id) == ["price_2", "price_3"])
        let first = try await stripe.prices.list(.init(product: "prod_1", limit: 1))
        #expect(first == Stripe.List(data: [prices[0]], hasMore: true))
        #expect(try await stripe.prices.list(.init(product: "prod_1", limit: 1, startingAfter: "price_1")).data == [prices[1]])
    }

    @Test(.timeLimit(.minutes(1)))
    func `the served fake lists, retrieves, previews and pays invoices`() async throws {
        let paid = Stripe.Invoice(id: "in_1", amountPaid: 3_600, currency: .init(.eur), subscription: .id("sub_1"), customer: .id("cus_1"), status: .paid, total: 3_600)
        let open = Stripe.Invoice(id: "in_2", amountPaid: 0, currency: .init(.eur), subscription: .id("sub_1"), customer: .id("cus_1"), status: .open, total: 3_600, amountDue: 3_600)
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([], invoices: [paid, open])))

        #expect(try await stripe.invoices.list(.init(subscription: "sub_1")).data == [paid, open])
        #expect(try await stripe.invoices.list(.init(customer: "cus_1", status: .open)).data == [open])
        #expect(try await stripe.invoices.retrieve(id: "in_1", expand: []) == paid)
        #expect(try await stripe.invoices.preview(.init(subscription: "sub_1")) == open)
        let settled = try await stripe.invoices.pay(id: "in_2", .init(paymentMethod: "pm_2"))
        #expect(settled.status == .paid)
        #expect(settled.amountPaid == 3_600)
        await #expect(throws: Stripe.Failure.self) { try await stripe.invoices.pay(id: "in_1", .init()) }
        await #expect(throws: Stripe.Failure.refused(.missing("in_9", kind: "invoice"), .notFound)) {
            try await stripe.invoices.retrieve(id: "in_9", expand: [])
        }
    }
}
