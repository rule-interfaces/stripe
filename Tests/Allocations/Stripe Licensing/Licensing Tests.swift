#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP_Client
    import Licensing
    import Licensing_Shop
    import Stripe
    import Stripe_Licensing
    import Stripe_Test_Support
    import Testing

    extension Allocations {
        static let network = HTTP.Client.answered { _ in IETF.RFC.`9110`.Message.Response<[Byte]>(status: .ok) }

        static let held = Stripe.API.holding([])
        static let purchases = Licensing.Shop.Purchases.stripe(held, secret: "whsec_invented")
        static let company = Stripe.Checkout.Session.Create.Field(key: "company", label: .init(type: .custom, custom: "Company"), type: .text)

        @Test
        func `Licensing.Checkout.stripe(key:secret:over:taxCode:company:billingAddress:managedPayments:version:tolerance:) makes the checkout of an account`() {
            // CEILING: the checkout keeps the whole Stripe.API over its client: one closure per call of the API, and the key and version fields, whose key text is too long to be kept inline.
            Self.record("Licensing.Checkout.stripe(key:secret:over:taxCode:company:billingAddress:managedPayments:version:tolerance:)", expected: 78) {
                Benchmark.consume(
                    Licensing.Checkout.stripe(
                        key: "sk_test_invented",
                        secret: "whsec_invented",
                        over: Self.network,
                        taxCode: "txcd_1",
                        company: Self.company,
                        billingAddress: .auto,
                        managedPayments: .init(enabled: true)
                    )
                )
            }
        }

        @Test
        func `Licensing.Meter.stripe(_:secret:billingAddress:managedPayments:) makes the meter over an API`() {
            // CEILING: the meter is four closures, each keeping what it calls.
            Self.record("Licensing.Meter.stripe(_:secret:billingAddress:managedPayments:)", expected: 4) {
                Benchmark.consume(Licensing.Meter.stripe(Self.held, secret: "whsec_invented", billingAddress: .auto, managedPayments: .init(enabled: true)))
            }
        }

        @Test
        func `Licensing.Payouts.stripe(_:) makes the payouts over an API`() {
            // CEILING: the payouts are four closures, each keeping the API.
            Self.record("Licensing.Payouts.stripe(_:)", expected: 4) { Benchmark.consume(Licensing.Payouts.stripe(Self.held)) }
        }

        @Test
        func `Licensing.Shop.Account.stripe(_:purchases:) makes the account of a shop`() {
            // CEILING: the account keeps a closure over the mode, which names its sessions.
            Self.record("Licensing.Shop.Account.stripe(_:purchases:)", expected: 1) { Benchmark.consume(Licensing.Shop.Account.stripe(.test, purchases: Self.purchases)) }
        }

        @Test
        func `Licensing.Shop.Purchases.stripe(_:secret:tolerance:) makes the purchases over an API`() {
            // CEILING: the purchases are seven closures, each keeping what it calls.
            Self.record("Licensing.Shop.Purchases.stripe(_:secret:tolerance:)", expected: 7) {
                Benchmark.consume(Licensing.Shop.Purchases.stripe(Self.held, secret: "whsec_invented"))
            }
        }

        @Test
        func `Licensing.Shop.Purchases.stripe(key:secret:over:version:tolerance:) makes the purchases of an account`() {
            // CEILING: the Stripe.API over the client (one closure per call of the API, and the key and version fields) and the seven closures of the purchases.
            Self.record("Licensing.Shop.Purchases.stripe(key:secret:over:version:tolerance:)", expected: 81) {
                Benchmark.consume(Licensing.Shop.Purchases.stripe(key: "sk_test_invented", secret: "whsec_invented", over: Self.network))
            }
        }

        @Test
        func `Licensing.Meter.stripe(key:secret:over:billingAddress:managedPayments:version:) makes the meter of an account`() {
            // CEILING: the meter keeps the whole Stripe.API over its client: one closure per call of the API, and the key and version fields, whose key text is too long to be kept inline.
            Self.record("Licensing.Meter.stripe(key:secret:over:billingAddress:managedPayments:version:)", expected: 78) {
                Benchmark.consume(
                    Licensing.Meter.stripe(key: "sk_test_invented", secret: "whsec_invented", over: Self.network, billingAddress: .auto, managedPayments: .init(enabled: true))
                )
            }
        }

        @Test
        func `Licensing.Payouts.stripe(key:over:version:) makes the payouts of an account`() {
            // CEILING: the payouts keep the whole Stripe.API over its client: one closure per call of the API, and the key and version fields, whose key text is too long to be kept inline.
            Self.record("Licensing.Payouts.stripe(key:over:version:)", expected: 78) {
                Benchmark.consume(Licensing.Payouts.stripe(key: "sk_test_invented", over: Self.network))
            }
        }
    }
#endif
