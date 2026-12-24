import Coder_Macros
public import ISO_3166_2
public import JSON
import JSON_ISO_3166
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
        public var country: ISO.`3166`.`2`.Territory?

        public init(brand: Brand, last4: String, month: Int64, year: Int64, country: ISO.`3166`.`2`.Territory? = nil) {
            self.brand = brand
            self.last4 = last4
            self.month = month
            self.year = year
            self.country = country
        }
    }
}
