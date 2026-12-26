#if Licensing
    import Licensing
    import Stripe
    import Stripe_Licensing
    import Testing
    import Time

    @Suite struct `Licensing.Payout.Redirection Tests` {
        static let moment: Int64 = 1_800_000_000

        static func delivery(_ type: String, account: String? = "acct_1", secret: String = "whsec_accounts", live: Bool = true) -> Licensing.Checkout.Delivery {
            let account = account.map { #""account":"\#($0)","# } ?? ""
            let body = #"{"id":"evt_1","object":"event",\#(account)"created":1799999990,"livemode":\#(live),"type":"\#(type)","data":{"object":{"id":"ba_1","object":"bank_account"}}}"#
            let bytes = Array(body.utf8)
            return .init(
                body: bytes,
                signature: Stripe.Webhook.Signature(of: bytes, stamp: String(moment), secret: secret).description,
                moment: Time.Instant(secondsSinceUnixEpoch: moment)
            )
        }

        @Test(arguments: ["created", "updated", "deleted"])
        func `a bank account or card that is added, changed or removed is read with its account and Stripe's moment`(change: String) throws {
            let type = "account.external_account.\(change)"
            let moment = Time.Instant(secondsSinceUnixEpoch: 1_799_999_990)
            #expect(try Licensing.Payout.Redirection(Self.delivery(type), secret: "whsec_accounts") == .init(account: "acct_1", moment: moment, mode: .live))
            #expect(try Licensing.Payout.Redirection(Self.delivery(type, live: false), secret: "whsec_accounts")?.mode == .test)
        }

        @Test func `another event is nothing, a forged one and one without its account are refused`() throws {
            #expect(try Licensing.Payout.Redirection(Self.delivery("account.updated"), secret: "whsec_accounts") == nil)
            #expect(throws: Licensing.Checkout.Failure.forged) {
                try Licensing.Payout.Redirection(Self.delivery("account.external_account.created"), secret: "whsec_other")
            }
            #expect(throws: Licensing.Checkout.Failure.malformed) {
                try Licensing.Payout.Redirection(Self.delivery("account.external_account.created", account: nil), secret: "whsec_accounts")
            }
        }
    }
#endif
