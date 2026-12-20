import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Subscription.Create {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Item: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var price: Stripe.Identifier<Stripe.Price>
        public var quantity: Cardinal?

        public init(price: Stripe.Identifier<Stripe.Price>, quantity: Cardinal? = nil) {
            self.price = price
            self.quantity = quantity
        }
    }
}
