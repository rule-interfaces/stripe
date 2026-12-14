public import Stripe

extension Stripe.Connect.API {
    public static func holding(_ accounts: [Stripe.Account] = []) -> Self {
        Self(accounts: .holding(accounts), links: .holding(), transfers: .holding(accounts))
    }
}
