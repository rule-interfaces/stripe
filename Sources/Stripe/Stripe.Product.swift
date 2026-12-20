public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Product: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Product>
        public var name: String?

        public init(id: Stripe.Identifier<Product>, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
