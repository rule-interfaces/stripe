#if Licensing && Shop
    import Licensing
    import Licensing_Shop
    import Stripe
    import Stripe_Licensing
    import Stripe_Test_Support
    import Testing

    @Suite struct `Licensing.Shop.Account Tests` {
        @Test func `an account names the sessions of its mode`() {
            let account = Licensing.Shop.Account.stripe(.test, purchases: .stripe(.holding([]), secret: "whsec_invented"))
            #expect(account.names("cs_test_1"))
            #expect(!account.names("cs_live_1"))
            #expect(!account.names("pi_1"))
        }
    }
#endif
