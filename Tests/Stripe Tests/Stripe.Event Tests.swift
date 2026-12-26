import JSON
import Stripe
import Testing

extension Stripe.API.Test.Unit {
    @Test
    func `a failed invoice payment is its own kind and its object is the invoice`() throws {
        let body = """
            {"id":"evt_1","object":"event","api_version":"2025-03-31.basil","created":1743465700,"livemode":false,\
            "type":"invoice.payment_failed","data":{"object":{"id":"in_1","object":"invoice","amount_due":3600,"amount_paid":0,\
            "attempt_count":1,"currency":"eur","customer":"cus_1","hosted_invoice_url":"https://invoice.stripe.com/i/acct_1/test_1",\
            "parent":{"subscription_details":{"metadata":{},"subscription":"sub_1"},"type":"subscription_details"},"status":"open","total":3600}}}
            """
        let event = try Stripe.Event(Array(body.utf8))
        let invoice = try event.object(Stripe.Invoice.self)

        #expect(event.kind == .declined)
        #expect(invoice.status == .open)
        #expect(invoice.due == 3_600)
        #expect(invoice.parent?.subscriptionDetails?.subscription?.id == "sub_1")
    }

    @Test
    func `a succeeded invoice payment is its own kind and its object is the invoice`() throws {
        let body = """
            {"id":"evt_2","object":"event","api_version":"2025-03-31.basil","created":1743465800,"livemode":false,\
            "type":"invoice.payment_succeeded","data":{"object":{"id":"in_1","object":"invoice","amount_due":3600,\
            "amount_paid":3600,"currency":"eur","customer":"cus_1","number":"ABC-0001","status":"paid","total":3600}}}
            """
        let event = try Stripe.Event(Array(body.utf8))
        let invoice = try event.object(Stripe.Invoice.self)

        #expect(event.kind == .settled)
        #expect(invoice.status == .paid)
        #expect(invoice.paid == 3_600)
        #expect(invoice.number == "ABC-0001")
    }

    @Test
    func `a succeeded payment intent is its own kind and its object is the payment intent`() throws {
        let body = """
            {"id":"evt_3","object":"event","api_version":"2025-03-31.basil","created":1743465900,"livemode":false,\
            "type":"payment_intent.succeeded","data":{"object":{"id":"pi_1","object":"payment_intent","amount":3600,\
            "amount_received":3600,"currency":"eur","customer":"cus_1","latest_charge":"ch_1","metadata":{},\
            "payment_method":"pm_1","status":"succeeded"}}}
            """
        let event = try Stripe.Event(Array(body.utf8))
        let intent = try event.object(Stripe.Payment.Intent.self)

        #expect(event.kind == .charged)
        #expect(intent.status == .succeeded)
        #expect(intent.amount == 3_600)
        #expect(intent.latestCharge?.id == "ch_1")
    }

    @Test
    func `a failed payment intent is its own kind and its object is the payment intent`() throws {
        let body = """
            {"id":"evt_4","object":"event","api_version":"2025-03-31.basil","created":1743466000,"livemode":false,\
            "type":"payment_intent.payment_failed","data":{"object":{"id":"pi_2","object":"payment_intent","amount":3600,\
            "currency":"eur","customer":"cus_1","last_payment_error":{"code":"card_declined","type":"card_error"},\
            "metadata":{},"payment_method":null,"status":"requires_payment_method"}}}
            """
        let event = try Stripe.Event(Array(body.utf8))
        let intent = try event.object(Stripe.Payment.Intent.self)

        #expect(event.kind == .refused)
        #expect(intent.status == .needsMethod)
        #expect(intent.method == nil)
    }

    @Test(arguments: [("created", Stripe.Event.Kind.added), ("updated", .altered), ("deleted", .removed)])
    func `a change of a connected account's bank account names the account it happened on`(change: String, kind: Stripe.Event.Kind) throws {
        let body = """
            {"id":"evt_5","object":"event","account":"acct_1","api_version":"2025-03-31.basil","created":1743466100,"livemode":true,\
            "type":"account.external_account.\(change)","data":{"object":{"id":"ba_1","object":"bank_account","account":"acct_1","country":"NL",\
            "currency":"eur","default_for_currency":true,"last4":"4300","status":"new"}}}
            """
        let event = try Stripe.Event(Array(body.utf8))
        #expect(event.kind == kind)
        #expect(event.account == "acct_1")
        #expect(event.livemode == .live)
    }

    @Test
    func `no new kind shares a name or a type with the kinds before it`() {
        let kinds: [Stripe.Event.Kind] = [.declined, .settled, .charged, .refused, .added, .altered, .removed]

        #expect(
            kinds.map(\.rawValue) == [
                "invoice.payment_failed", "invoice.payment_succeeded", "payment_intent.succeeded", "payment_intent.payment_failed", "account.external_account.created",
                "account.external_account.updated", "account.external_account.deleted",
            ]
        )
        #expect(Set(Stripe.Event.Kind.allCases.map(\.rawValue)).count == Stripe.Event.Kind.allCases.count)
    }
}
