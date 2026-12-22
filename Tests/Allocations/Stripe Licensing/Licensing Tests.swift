#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP_Client
    import Licensing
    import Stripe
    import Stripe_Licensing
    import Testing

    extension Allocations {
        static let network = HTTP.Client.answered { _ in IETF.RFC.`9110`.Message.Response<[Byte]>(status: .ok) }

        @Test
        func `Licensing.Meter.stripe(key:secret:over:billingAddress:managedPayments:version:) makes the meter of an account`() {
            // CEILING: the meter keeps the whole Stripe.API over its client: one closure per call of the API, and the key and version fields, whose key text is too long to be kept inline.
            Self.record("Licensing.Meter.stripe(key:secret:over:billingAddress:managedPayments:version:)", expected: 76) {
                Benchmark.consume(
                    Licensing.Meter.stripe(key: "sk_test_invented", secret: "whsec_invented", over: Self.network, billingAddress: .auto, managedPayments: .init(enabled: true))
                )
            }
        }

        @Test
        func `Licensing.Payouts.stripe(key:over:version:) makes the payouts of an account`() {
            // CEILING: the payouts keep the whole Stripe.API over its client: one closure per call of the API, and the key and version fields, whose key text is too long to be kept inline.
            Self.record("Licensing.Payouts.stripe(key:over:version:)", expected: 76) {
                Benchmark.consume(Licensing.Payouts.stripe(key: "sk_test_invented", over: Self.network))
            }
        }
    }
#endif
