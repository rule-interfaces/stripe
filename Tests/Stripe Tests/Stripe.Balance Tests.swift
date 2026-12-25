import HTTP_Router_Interface
import JSON
import Stripe
import Stripe_Test_Support
import Testing

@Suite
struct `Stripe.Balance Tests` {
    static let recorded = """
        {"object":"list","url":"/v1/balance_transactions","has_more":true,"data":[\
        {"id":"txn_1","object":"balance_transaction","amount":6050,"available_on":1800600000,"created":1800000000,\
        "currency":"eur","description":"Licence","exchange_rate":null,"fee":121,"net":5929,"type":"charge",\
        "source":{"id":"ch_1","object":"charge","refunded":false,"disputed":false,"payment_intent":"pi_1","currency":"eur",\
        "balance_transaction":"txn_1"}},\
        {"id":"txn_2","object":"balance_transaction","amount":-6050,"created":1800000100,"currency":"eur",\
        "description":"REFUND FOR CHARGE","fee":0,"net":-6050,"type":"refund",\
        "source":{"id":"re_1","object":"refund","status":"succeeded","charge":"ch_1","payment_intent":"pi_1"}},\
        {"id":"txn_3","object":"balance_transaction","amount":-6050,"created":1800000200,"currency":"eur",\
        "description":null,"fee":1500,"net":-7550,"type":"adjustment",\
        "source":{"id":"dp_1","object":"dispute","charge":"ch_1","payment_intent":"pi_1"}},\
        {"id":"txn_4","object":"balance_transaction","amount":-1000,"created":1800000300,"currency":"eur",\
        "fee":0,"net":-1000,"type":"payout","source":{"id":"po_1","object":"payout","amount":1000}},\
        {"id":"txn_5","object":"balance_transaction","amount":-20,"created":1800000400,"currency":"eur",\
        "fee":0,"net":-20,"type":"a_type_stripe_adds_later","source":null},\
        {"id":"txn_6","object":"balance_transaction","amount":10,"created":1800000500,"currency":"eur",\
        "fee":0,"net":10,"type":"payment","source":"py_1"}]}
        """

    @Test
    func `balance transactions are listed by page with each source expanded`() throws {
        let call = Stripe.API.Call.balance(
            .transactions(.list(.init(limit: 100, startingAfter: "txn_1", expand: [.init(.source)])))
        )

        #expect(
            try Stripe.API.router.request(for: call).target.reference
                == "/v1/balance_transactions?limit=100&starting_after=txn_1&expand%5B0%5D=data.source"
        )
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `the page after a transaction keeps the limit and the expansion in Stripe's query`() throws {
        let page = Stripe.Balance.Transaction.Page(limit: 100, expand: [.init(.source)]).after("txn_1")

        #expect(
            try Stripe.API.router.request(for: .balance(.transactions(.list(page)))).target.reference
                == "/v1/balance_transactions?limit=100&starting_after=txn_1&expand%5B0%5D=data.source"
        )
    }

    @Test
    func `a refunded payment and a transfer are read as their kinds`() throws {
        let recorded = """
            {"object":"list","url":"/v1/balance_transactions","has_more":false,"data":[\
            {"id":"txn_1","object":"balance_transaction","amount":-500,"created":1800000000,"currency":"eur",\
            "fee":0,"net":-500,"type":"payment_refund","source":"pyr_1"},\
            {"id":"txn_2","object":"balance_transaction","amount":-300,"created":1800000100,"currency":"eur",\
            "fee":0,"net":-300,"type":"transfer","source":"tr_1"}]}
            """
        let list = try Stripe.List<Stripe.Balance.Transaction>.coder.parse(recorded)

        #expect(list.data.map(\.type) == [.paymentRefund, .transfer])
    }

    @Test
    func `a recorded list is read with its charge, refund, dispute and other sources`() throws {
        let list = try Stripe.List<Stripe.Balance.Transaction>.coder.parse(Self.recorded)

        #expect(list.hasMore)
        #expect(list.data.map(\.type) == [.charge, .refund, .adjustment, .payout, .init(rawValue: "a_type_stripe_adds_later"), .payment])
        #expect(list.data.map(\.net) == [5929, -6050, -7550, -1000, -20, 10])
        #expect(list.data.map { $0.source?.id } == ["ch_1", "re_1", "dp_1", "po_1", nil, "py_1"])
        #expect(list.data.first?.description == "Licence")
        #expect(list.data.first?.created == 1_800_000_000)
        #expect(
            list.data.first?.source
                == .charge(.init(id: "ch_1", refunded: false, disputed: false, intent: "pi_1", currency: .init(.eur), balanceTransaction: .id("txn_1")))
        )
        #expect(
            list.data.dropFirst().first?.source
                == .refund(.init(id: "re_1", status: .succeeded, paymentIntent: .id("pi_1"), charge: .id("ch_1")))
        )
        #expect(list.data.dropFirst(2).first?.source == .dispute(.init(id: "dp_1", paymentIntent: .id("pi_1"), charge: .id("ch_1"))))
        #expect(list.data.dropFirst(3).first?.source == .other("po_1", object: "payout"))
        #expect(list.data.last?.source == .id("py_1"))
    }

    @Test
    func `a list of expanded sources crosses the served api unchanged`() async throws {
        let list = try Stripe.List<Stripe.Balance.Transaction>.coder.parse(Self.recorded)
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([], transactions: list.data)))

        #expect(try await stripe.balance.transactions.list(.init()).data == list.data)
    }

    @Test
    func `a session of a list is read with what a sale needs`() throws {
        let recorded = """
            {"object":"list","url":"/v1/checkout/sessions","has_more":false,"data":[{"id":"cs_1","object":"checkout.session",\
            "created":1800000000,"livemode":true,"mode":"payment","status":"complete","payment_status":"paid",\
            "client_reference_id":"order-7","metadata":{"order":"7"},"payment_link":"plink_1","url":null,\
            "payment_intent":{"id":"pi_1","object":"payment_intent","latest_charge":{"id":"ch_1","object":"charge",\
            "refunded":false,"disputed":false}}}]}
            """
        let session = try #require(try Stripe.List<Stripe.Checkout.Session>.coder.parse(recorded).data.first)

        #expect(session.reference == "order-7")
        #expect(session.status == .complete)
        #expect(session.payment == .paid)
        #expect(session.metadata == ["order": "7"])
        #expect(session.link?.id == "plink_1")
        #expect(session.livemode == .live)
        #expect(session.intent?.object?.latestCharge?.object?.id == "ch_1")
    }
}
