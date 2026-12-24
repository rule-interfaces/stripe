public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Dispute: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Dispute>
        public var paymentIntent: Stripe.Expandable<Stripe.Payment.Intent>?
        public var charge: Stripe.Expandable<Stripe.Charge>?

        public init(
            id: Stripe.Identifier<Dispute>,
            paymentIntent: Stripe.Expandable<Stripe.Payment.Intent>? = nil,
            charge: Stripe.Expandable<Stripe.Charge>? = nil
        ) {
            self.id = id
            self.paymentIntent = paymentIntent
            self.charge = charge
        }
    }
}
