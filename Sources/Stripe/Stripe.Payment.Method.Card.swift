import Coder_Macros
public import ISO_3166_2
public import JSON
import JSON_ISO_3166
public import JSON_Macros
import Product_Macro

extension Stripe.Payment.Method {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Card: JSON.Coded, Hashable, Sendable {
        public var brand: Brand
        public var last4: String
        @Named("exp_month")
        public var month: Int64
        @Named("exp_year")
        public var year: Int64
        public var country: ISO.`3166`.`2`.Territory?
    }
}
