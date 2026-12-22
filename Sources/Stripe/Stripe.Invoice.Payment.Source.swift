import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Invoice.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Source: JSON.Coded, Hashable, Sendable {
        @Named("payment_intent")
        public var intent: Stripe.Identifier<Stripe.Payment.Intent>?

        public init(intent: Stripe.Identifier<Stripe.Payment.Intent>? = nil) {
            self.intent = intent
        }
    }
}
