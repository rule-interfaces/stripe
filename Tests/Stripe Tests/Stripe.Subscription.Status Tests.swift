import Stripe
import Stripe_Test_Support
import Testing

extension Stripe.API.Test.Unit {
    @Test
    func `a subscription is active while it is active or in its trial, and in no other status`() {
        let active = Stripe.Subscription.Status.allCases.filter(\.isActive)
        #expect(active == [.trialing, .active])
    }
}
