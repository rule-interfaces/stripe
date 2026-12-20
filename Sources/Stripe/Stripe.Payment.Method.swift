public import JSON
public import JSON_Macros

extension Stripe.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Method: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Method>
        public var card: Card?
        public var customer: Stripe.Identifier<Stripe.Customer>?

        public init(id: Stripe.Identifier<Method>, card: Card? = nil, customer: Stripe.Identifier<Stripe.Customer>? = nil) {
            self.id = id
            self.card = card
            self.customer = customer
        }
    }
}

extension Stripe.Payment.Method: Stripe.Listed {}
