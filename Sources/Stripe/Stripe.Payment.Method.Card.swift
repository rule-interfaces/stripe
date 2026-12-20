public import JSON
public import JSON_Macros

extension Stripe.Payment.Method {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Card: JSON.Coded, Hashable, Sendable {
        public var brand: Brand
        public var last4: String
        public var expMonth: Int64
        public var expYear: Int64

        public init(brand: Brand, last4: String, expMonth: Int64, expYear: Int64) {
            self.brand = brand
            self.last4 = last4
            self.expMonth = expMonth
            self.expYear = expYear
        }
    }
}
