import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Item: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Item>
        public var price: Stripe.Price?
        public var quantity: Cardinal?
        public var currentPeriodEnd: Int64?

        public init(
            id: Stripe.Identifier<Item>,
            price: Stripe.Price? = nil,
            quantity: Cardinal? = nil,
            currentPeriodEnd: Int64? = nil
        ) {
            self.id = id
            self.price = price
            self.quantity = quantity
            self.currentPeriodEnd = currentPeriodEnd
        }
    }
}
