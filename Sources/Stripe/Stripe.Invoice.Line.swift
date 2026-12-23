import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Line: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Line>
        public var amount: Int64
        public var currency: Stripe.Currency?
        public var description: String?
        public var quantity: Cardinal?
        public var period: Period?
        public var pricing: Pricing?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var parent: Parent?

        public init(
            id: Stripe.Identifier<Line>,
            amount: Int64,
            currency: Stripe.Currency? = nil,
            description: String? = nil,
            quantity: Cardinal? = nil,
            period: Period? = nil,
            pricing: Pricing? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            parent: Parent? = nil
        ) {
            self.id = id
            self.amount = amount
            self.currency = currency
            self.description = description
            self.quantity = quantity
            self.period = period
            self.pricing = pricing
            self.subscription = subscription
            self.parent = parent
        }
    }
}
