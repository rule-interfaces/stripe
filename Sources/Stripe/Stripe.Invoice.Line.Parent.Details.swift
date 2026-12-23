public import JSON
public import JSON_Macros

extension Stripe.Invoice.Line.Parent {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Details: JSON.Coded, Hashable, Sendable {
        public var subscription: Stripe.Expandable<Stripe.Subscription>?

        public init(subscription: Stripe.Expandable<Stripe.Subscription>? = nil) {
            self.subscription = subscription
        }
    }
}
