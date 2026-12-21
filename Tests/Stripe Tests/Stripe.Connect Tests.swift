import Email
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import ISO_3166
import Interface
import JSON
import Stripe
import Stripe_Test_Support
import Testing

extension Stripe.API.Test.Unit {
    @Test
    func `a transfer to a connected account is posted as a form, and the key as a header`() throws {
        let transfer = Stripe.Transfer.Create(
            amount: 1_250,
            currency: Stripe.Currency(.eur),
            destination: "acct_1",
            group: "payout-2026-11",
            metadata: ["creator": "ada"]
        )
        let call = Stripe.API.Call.connect(.transfers(.create(transfer, key: "payout-ada-2026-11-eur")))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/transfers")
        #expect(
            text(request.content)
                == "amount=1250&currency=eur&destination=acct_1&transfer_group=payout-2026-11&metadata%5Bcreator%5D=ada"
        )
        #expect(request.headers[Stripe.Idempotency.Key.field].first?.text == "payout-ada-2026-11-eur")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `an express account asks for transfers, and its onboarding link names its two addresses`() throws {
        let account = try Stripe.API.Call.connect(.accounts(.create(.init(email: Email.Address("ada@example.com")), key: nil)))
        let request = try Stripe.API.router.request(for: account)

        #expect(request.target.reference == "/v1/accounts")
        #expect(text(request.content) == "type=express&email=ada%40example.com&capabilities%5Btransfers%5D%5Brequested%5D=true")
        #expect(try Stripe.API.Laws.reads(account))

        let link = Stripe.API.Call.connect(
            .links(
                .create(
                    .init(
                        account: "acct_1",
                        refresh: IETF.RFC.`3986`.URI(unchecked: "https://example.com/again"),
                        back: IETF.RFC.`3986`.URI(unchecked: "https://example.com/done")
                    )
                )
            )
        )
        let linked = try Stripe.API.router.request(for: link)

        #expect(linked.target.reference == "/v1/account_links")
        #expect(
            text(linked.content)
                == "account=acct_1&refresh_url=https%3A%2F%2Fexample.com%2Fagain&return_url=https%3A%2F%2Fexample.com%2Fdone&type=account_onboarding"
        )
        #expect(try Stripe.API.Laws.reads(link))

        let retrieve = Stripe.API.Call.connect(.accounts(.retrieve(id: "acct_1")))
        #expect(try Stripe.API.router.request(for: retrieve).target.reference == "/v1/accounts/acct_1")
        #expect(try Stripe.API.Laws.reads(retrieve))
    }

    @Test
    func `an account and a transfer as Stripe sends them are read`() throws {
        let account = try Stripe.Account.coder.parse(
            #"{"id":"acct_1","object":"account","email":"ada@example.com","country":"NL","payouts_enabled":true,"details_submitted":true,"metadata":{}}"#
        )
        #expect(try account == Stripe.Account(id: "acct_1", email: Email.Address("ada@example.com"), country: ISO.`3166`.Territory("NL"), payable: true, submitted: true, metadata: [:]))

        let transfer = try Stripe.Transfer.coder.parse(
            #"{"id":"tr_1","object":"transfer","amount":1250,"currency":"eur","destination":"acct_1","transfer_group":"payout-2026-11","created":1765400000,"livemode":false,"reversed":false,"metadata":{"creator":"ada"}}"#
        )
        #expect(transfer.id == "tr_1")
        #expect(transfer.amount == 1_250)
        #expect(transfer.destination == "acct_1")
        #expect(transfer.group == "payout-2026-11")
    }
}

extension Stripe.API.Test.Integration {
    @Test(.timeLimit(.minutes(1)))
    func `the served fake opens an account, links it, and transfers only to an account that can be paid`() async throws {
        let ready = Stripe.Account(id: "acct_ready", payable: true)
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([], accounts: [ready, Stripe.Account(id: "acct_new", payable: false)])))

        #expect(try await stripe.connect.accounts.create(.init(email: Email.Address("ada@example.com")), key: "ada").id == "acct_test_ada")
        #expect(try await stripe.connect.accounts.retrieve(id: "acct_ready") == ready)
        let link = try await stripe.connect.links.create(
            .init(
                account: "acct_new",
                refresh: IETF.RFC.`3986`.URI(unchecked: "https://example.com/again"),
                back: IETF.RFC.`3986`.URI(unchecked: "https://example.com/done")
            )
        )
        #expect(link.url.value == "https://connect.stripe.com/setup/e/acct_new")

        let transfer = Stripe.Transfer.Create(amount: 500, currency: Stripe.Currency(.eur), destination: "acct_ready")
        #expect(try await stripe.connect.transfers.create(transfer, key: "k1").id == "tr_test_k1")
        await #expect(throws: Stripe.Failure.self) {
            try await stripe.connect.transfers.create(.init(amount: 500, currency: Stripe.Currency(.eur), destination: "acct_new"), key: nil)
        }
    }
}
