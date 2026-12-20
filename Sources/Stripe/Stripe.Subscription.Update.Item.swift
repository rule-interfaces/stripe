import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Subscription.Update {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Item: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var id: Stripe.Identifier<Stripe.Subscription.Item>?
        public var deleted: Bool?
        public var price: Stripe.Identifier<Stripe.Price>?
        public var quantity: Cardinal?

        public init(
            id: Stripe.Identifier<Stripe.Subscription.Item>? = nil,
            deleted: Bool? = nil,
            price: Stripe.Identifier<Stripe.Price>? = nil,
            quantity: Cardinal? = nil
        ) {
            self.id = id
            self.deleted = deleted
            self.price = price
            self.quantity = quantity
        }
    }
}

extension Stripe.Subscription.Update.Item {
    public static func kept(_ id: Stripe.Identifier<Stripe.Subscription.Item>, quantity: Cardinal? = nil) -> Self {
        Self(id: id, quantity: quantity)
    }

    public static func deleted(_ id: Stripe.Identifier<Stripe.Subscription.Item>) -> Self {
        Self(id: id, deleted: true)
    }

    public static func added(_ price: Stripe.Identifier<Stripe.Price>, quantity: Cardinal? = nil) -> Self {
        Self(price: price, quantity: quantity)
    }
}
