#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe
    import Testing

    extension Allocations {
        static let thanksAddress = IETF.RFC.`3986`.URI(unchecked: "https://example.com/thanks")
        static let leftAddress = IETF.RFC.`3986`.URI(unchecked: "https://example.com/left")
        static let euro = Stripe.Currency(.eur)
        static let licence = Stripe.Checkout.Session.Create.Item.Price.Product(name: "Licence")
        static let licencePrice = Stripe.Checkout.Session.Create.Item.Price(currency: euro, unitAmount: 1_500, productData: licence)
        static let companyLabel = Stripe.Checkout.Session.Create.Field.Label(type: .custom, custom: "Company")
        static let lineItems: [Stripe.Checkout.Session.Create.Item] = [Stripe.Checkout.Session.Create.Item(definition: licencePrice, quantity: nil)]
        static let orderMetadata: [String: String] = ["order": "7"]

        @Test
        func
            `Stripe.Checkout.Session.init(id:created:livemode:mode:status:url:metadata:reference:payment:link:intent:customer:details:amountTotal:totals:currency:subscription:customFields:) keeps the session`()
        {
            Self.record(
                "Stripe.Checkout.Session.init(id:created:livemode:mode:status:url:metadata:reference:payment:link:intent:customer:details:amountTotal:totals:currency:subscription:customFields:)",
                expected: 0
            ) {
                Benchmark.consume(
                    Stripe.Checkout.Session(id: "cs_1", created: 1, livemode: .test, mode: .payment, status: nil, url: Self.thanksAddress, metadata: Self.orderMetadata)
                )
            }
        }

        @Test
        func
            `Stripe.Checkout.Session.Create.init(mode:destination:cancellation:lineItems:metadata:address:tax:customFields:subscriptionData:creation:invoicing:managedPayments:email:) keeps the request`()
        {
            Self.record(
                "Stripe.Checkout.Session.Create.init(mode:destination:cancellation:lineItems:metadata:address:tax:customFields:subscriptionData:creation:invoicing:managedPayments:email:)",
                expected: 0
            ) {
                Benchmark.consume(
                    Stripe.Checkout.Session.Create(
                        mode: .payment,
                        destination: .init(rawValue: "https://example.com/thanks"),
                        cancellation: Self.leftAddress,
                        lineItems: Self.lineItems,
                        metadata: Self.orderMetadata
                    )
                )
            }
        }

        @Test
        func `Stripe.Checkout.Session.Create.Field.init(key:label:type:text:) keeps the field`() {
            Self.record("Stripe.Checkout.Session.Create.Field.init(key:label:type:text:)", expected: 0) {
                Benchmark.consume(Stripe.Checkout.Session.Create.Field(key: "company", label: Self.companyLabel, type: .text))
            }
        }

        @Test
        func `Stripe.Checkout.Session.Create.Field.Label.init(type:custom:) keeps the label`() {
            Self.record("Stripe.Checkout.Session.Create.Field.Label.init(type:custom:)", expected: 0) {
                Benchmark.consume(Stripe.Checkout.Session.Create.Field.Label(type: .custom, custom: "Company"))
            }
        }

        @Test
        func `Stripe.Checkout.Session.Create.Item.Price.init(currency:unitAmount:productData:recurring:) keeps the price`() {
            Self.record("Stripe.Checkout.Session.Create.Item.Price.init(currency:unitAmount:productData:recurring:)", expected: 0) {
                Benchmark.consume(Stripe.Checkout.Session.Create.Item.Price(currency: Self.euro, unitAmount: 1_500, productData: Self.licence))
            }
        }

        @Test
        func `Stripe.Checkout.Session.Create.Destination.init(_:) keeps the address`() {
            Self.record("Stripe.Checkout.Session.Create.Destination.init(_:)", expected: 0) {
                Benchmark.consume(Stripe.Checkout.Session.Create.Destination(Self.thanksAddress))
            }
        }

        @Test
        func `Stripe.Checkout.Session.Create.Destination.init(sessionAfter:) appends the placeholder`() {
            // CEILING: the address and the placeholder make one new string.
            Self.record("Stripe.Checkout.Session.Create.Destination.init(sessionAfter:)", expected: 1) {
                Benchmark.consume(Stripe.Checkout.Session.Create.Destination(sessionAfter: Self.thanksAddress))
            }
        }

        @Test
        func `Stripe.Checkout.Session.Create.Destination.init(_:session:) names the placeholder in the query`() {
            // CEILING: the address, the parameter and the placeholder make one new string, reserved once.
            Self.record("Stripe.Checkout.Session.Create.Destination.init(_:session:)", expected: 1) {
                Benchmark.consume(Stripe.Checkout.Session.Create.Destination(Self.thanksAddress, session: "session"))
            }
        }

        @Test
        func `Stripe.Billing.Portal.Session.init(id:url:customer:returnURL:livemode:) keeps the session`() {
            Self.record("Stripe.Billing.Portal.Session.init(id:url:customer:returnURL:livemode:)", expected: 0) {
                Benchmark.consume(Stripe.Billing.Portal.Session(id: "bps_1", url: Self.thanksAddress, returnURL: Self.leftAddress))
            }
        }

        @Test
        func `Stripe.Currency.init(_:) keeps the code`() {
            Self.record("Stripe.Currency.init(_:)", expected: 0) { Benchmark.consume(Stripe.Currency(.eur)) }
        }

        @Test
        func `Stripe.Currency.rawValue writes the code in lowercase`() {
            Self.record("Stripe.Currency.rawValue", expected: 0) { Benchmark.consume(Self.euro.rawValue) }
        }

        @Test
        func `Stripe.Invoice.init(id:paid:currency:net:subscription:parent:details:customer:number:status:total:due:created:start:end:lines:page:pdf:confirmationSecret:payments:) keeps the invoice`()
        {
            Self.record(
                "Stripe.Invoice.init(id:paid:currency:net:subscription:parent:details:customer:number:status:total:due:created:start:end:lines:page:pdf:confirmationSecret:payments:)",
                expected: 0
            ) {
                Benchmark.consume(Stripe.Invoice(id: "in_1", paid: 12_100, currency: Self.euro, subscription: .id("sub_1")))
            }
        }
    }
#endif
