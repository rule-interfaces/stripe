import Email
import HTTP
import HTTP_Router
import IETF_RFC_3986
import JSON
import Stripe
import Stripe_Test_Support
import Testing

extension Stripe.API.Test.Unit {
    @Test
    func `a customer is created with a form of what Stripe documents and the key as a header`() throws {
        let create = Stripe.Customer.Create(
            email: try Email.Address("a@example.com"),
            description: "Member",
            metadata: ["plan": "year"],
            paymentMethod: "pm_1",
            invoiceSettings: .init(defaultPaymentMethod: "pm_1"),
            balance: -500
        )
        let call = Stripe.API.Call.customers(.create(create, key: "order-7"))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/customers")
        #expect(
            text(request.content)
                == "email=a%40example.com&description=Member&metadata%5Bplan%5D=year&payment_method=pm_1"
                + "&invoice_settings%5Bdefault_payment_method%5D=pm_1&balance=-500"
        )
        #expect(request.headers[Stripe.Idempotency.Key.field].first?.text == "order-7")
        #expect(try Stripe.API.Laws.reads(call))
        #expect(try Stripe.API.Laws.reads(.customers(.create(.init(), key: nil))))
    }

    @Test
    func `a customer is retrieved by a GET on its own path`() throws {
        let call = Stripe.API.Call.customers(.retrieve(id: "cus_1"))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v1/customers/cus_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a customer is updated with a POST to its own path`() throws {
        let update = Stripe.Customer.Update(
            invoiceSettings: .init(
                defaultPaymentMethod: "pm_2",
                customFields: [.init(name: "Company", value: "A BV")]
            ),
            balance: 250,
            metadata: ["gift": "true"]
        )
        let call = Stripe.API.Call.customers(.update(id: "cus_1", update))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/customers/cus_1")
        #expect(
            text(request.content)
                == "invoice_settings%5Bdefault_payment_method%5D=pm_2"
                + "&invoice_settings%5Bcustom_fields%5D%5B0%5D%5Bname%5D=Company"
                + "&invoice_settings%5Bcustom_fields%5D%5B0%5D%5Bvalue%5D=A+BV&balance=250&metadata%5Bgift%5D=true"
        )
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a customer as Stripe documents it is read with its balance, metadata and default card`() throws {
        let body = """
            {"id":"cus_NffrFeUfNV2Hib","object":"customer","address":null,"balance":-500,"created":1680893993,"currency":null,\
            "default_source":null,"delinquent":false,"description":null,"discount":null,"email":"jennyrosen@example.com",\
            "invoice_prefix":"0759376C","invoice_settings":{"custom_fields":[{"name":"Company","value":"A BV"}],\
            "default_payment_method":"pm_1","footer":null,"rendering_options":null},"livemode":false,"metadata":{"plan":"year"},\
            "name":"Jenny Rosen","next_invoice_sequence":1,"phone":null,"preferred_locales":[],"shipping":null,"tax_exempt":"none","test_clock":null}
            """
        let customer = try Stripe.Customer.coder.parse(body)

        #expect(customer.id == "cus_NffrFeUfNV2Hib")
        #expect(try customer.email == Email.Address("jennyrosen@example.com"))
        #expect(customer.name == "Jenny Rosen")
        #expect(customer.balance == -500)
        #expect(customer.metadata == ["plan": "year"])
        #expect(customer.invoiceSettings?.defaultPaymentMethod?.id == "pm_1")
        #expect(customer.invoiceSettings?.customFields == [.init(name: "Company", value: "A BV")])
    }

    @Test
    func `a coupon is retrieved by a GET on its own path`() throws {
        let call = Stripe.API.Call.coupons(.retrieve(id: "SUMMER25"))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v1/coupons/SUMMER25")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a coupon as Stripe documents it is read with its duration, amount or percent, and validity`() throws {
        let percent = """
            {"id":"Z4OV52SU","object":"coupon","amount_off":null,"created":1678040164,"currency":null,"duration":"repeating",\
            "duration_in_months":3,"livemode":false,"max_redemptions":null,"metadata":{},"name":null,"percent_off":25.5,\
            "redeem_by":null,"times_redeemed":0,"valid":true}
            """
        let amount = """
            {"id":"GIFT10","object":"coupon","amount_off":1000,"created":1678040164,"currency":"eur","duration":"once",\
            "duration_in_months":null,"livemode":false,"max_redemptions":1,"metadata":{},"name":"Gift","percent_off":null,\
            "redeem_by":null,"times_redeemed":1,"valid":false}
            """
        let first = try Stripe.Coupon.coder.parse(percent)
        let second = try Stripe.Coupon.coder.parse(amount)

        #expect(first == Stripe.Coupon(id: "Z4OV52SU", duration: .repeating, durationInMonths: 3, percentOff: 25.5, valid: true))
        #expect(second == Stripe.Coupon(id: "GIFT10", name: "Gift", duration: .once, amountOff: 1_000, currency: .init(.eur), valid: false))
    }

    @Test(.timeLimit(.minutes(1)))
    func `the served fake keeps no change but answers a customer, a coupon and a refusal`() async throws {
        let customer = try Stripe.Customer(id: "cus_1", email: Email.Address("a@example.com"), balance: 100, metadata: ["a": "1"])
        let coupon = Stripe.Coupon(id: "SUMMER25", duration: .once, percentOff: 25, valid: true)
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([], customers: [customer], coupons: [coupon])))

        #expect(try await stripe.customers.retrieve(id: "cus_1") == customer)
        #expect(try await stripe.coupons.retrieve(id: "SUMMER25") == coupon)
        let updated = try await stripe.customers.update(
            id: "cus_1",
            .init(invoiceSettings: .init(defaultPaymentMethod: "pm_2"), balance: -50, metadata: ["b": "2"])
        )
        #expect(updated.balance == -50)
        #expect(updated.metadata == ["a": "1", "b": "2"])
        #expect(updated.invoiceSettings?.defaultPaymentMethod == .id("pm_2"))
        let created = try await stripe.customers.create(.init(email: Email.Address("b@example.com"), paymentMethod: "pm_3"), key: "k1")
        #expect(created.id == "cus_test_k1")
        #expect(created.invoiceSettings?.defaultPaymentMethod == .id("pm_3"))
        await #expect(throws: Stripe.Failure.refused(.missing("cus_9", kind: "customer"), .notFound)) {
            try await stripe.customers.retrieve(id: "cus_9")
        }
        await #expect(throws: Stripe.Failure.refused(.missing("nope", kind: "coupon"), .notFound)) {
            try await stripe.coupons.retrieve(id: "nope")
        }
    }
}
