import Email
import JSON
import Stripe
import Testing

extension Stripe.API.Test.Unit {
    @Test
    func `a buyer's address that does not parse is kept as Stripe wrote it`() throws {
        let session = try Stripe.Checkout.Session.coder.parse(
            #"{"id":"cs_test_1","created":1,"livemode":false,"mode":"payment","payment_status":"paid","customer_details":{"email":"not an address","name":"A"}}"#
        )

        #expect(session.details?.email == "not an address")
        #expect(session.details?.email?.address == nil)
        #expect(try Stripe.Contact("a@example.com").address == Email.Address("a@example.com"))
    }
}
