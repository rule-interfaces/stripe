#if Licensing
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import Licensing
    import Stripe
    import Stripe_Licensing
    import Testing
    import Time

    @Suite struct `Licensing.Meter Tests` {
        @Test(.timeLimit(.minutes(1))) func `a key that cannot be sent in a header refuses every call to Stripe`() async {
            let network = HTTP.Client.answered { _ in HTTP.Router.Response(status: .ok) }
            let meter = Licensing.Meter.stripe(
                key: "sk_test\n",
                secret: "whsec_invented",
                over: network,
                billingAddress: .required,
                managedPayments: .init(enabled: true)
            )
            let moment = Time.Instant(secondsSinceUnixEpoch: 1_800_000_000)

            await #expect(throws: Licensing.Checkout.Failure.unavailable(0)) {
                try await meter.open(offer: .init(holder: "account-7", price: "price_1", paid: "https://example.com/a", left: "https://example.com/b"))
            }
            await #expect(throws: Licensing.Checkout.Failure.unavailable(0)) {
                try await meter.report(reading: .init(event: "units", customer: "cus_1", units: 1, identifier: "sub_1-1", moment: moment))
            }
            await #expect(throws: Licensing.Checkout.Failure.unavailable(0)) {
                try await meter.manage(customer: "cus_1", back: "https://example.com/account")
            }
            await #expect(throws: (any Swift.Error).self) {
                try await meter.read(delivery: .init(body: [], signature: nil, moment: moment))
            }
        }
    }
#endif
