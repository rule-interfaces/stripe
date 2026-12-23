import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Payment.Method {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Card: JSON.Coded, Hashable, Sendable {
        public var brand: Brand
        public var last4: String
        @Named("exp_month")
        public var month: Int64
        @Named("exp_year")
        public var year: Int64
        public var country: String?

        public init(brand: Brand, last4: String, month: Int64, year: Int64, country: String? = nil) {
            self.brand = brand
            self.last4 = last4
            self.month = month
            self.year = year
            self.country = country
        }
    }
}
