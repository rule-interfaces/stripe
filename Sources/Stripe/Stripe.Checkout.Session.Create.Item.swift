import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Item: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var price: Stripe.Identifier<Stripe.Price>?
        @Named("price_data")
        public var definition: Price?
        public var quantity: Cardinal?

        public init(price: Stripe.Identifier<Stripe.Price>? = nil, definition: Price? = nil, quantity: Cardinal? = nil) {
            self.price = price
            self.definition = definition
            self.quantity = quantity
        }
    }
}
