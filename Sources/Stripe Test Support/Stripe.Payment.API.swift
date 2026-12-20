public import Stripe

extension Stripe.Payment.API {
    public static func holding(
        methods: [Stripe.Payment.Method] = [],
        intents: [Stripe.Payment.Intent] = []
    ) -> Self {
        Self(methods: .holding(methods), intents: .holding(intents))
    }
}
