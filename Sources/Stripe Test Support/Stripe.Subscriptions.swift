public import Stripe

extension Stripe.Subscriptions {
    public static func holding(_ subscriptions: [Stripe.Subscription]) -> Self {
        Self(
            retrieve: { input throws(Stripe.Failure) in
                guard let subscription = subscriptions.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "subscription"), .notFound)
                }
                return subscription
            }
        )
    }
}
