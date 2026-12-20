public import JSON
public import JSON_Macros

extension Stripe.Invoice.Line.Pricing {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Details: JSON.Coded, Hashable, Sendable {
        public var price: Stripe.Identifier<Stripe.Price>?
        public var product: Stripe.Identifier<Stripe.Product>?

        public init(price: Stripe.Identifier<Stripe.Price>? = nil, product: Stripe.Identifier<Stripe.Product>? = nil) {
            self.price = price
            self.product = product
        }
    }
}
