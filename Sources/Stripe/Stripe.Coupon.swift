import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Coupon: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Coupon>
        public var name: String?
        public var duration: Duration
        @Named("duration_in_months")
        public var months: Int64? = nil
        @Named("amount_off")
        public var amount: Int64? = nil
        public var currency: Stripe.Currency?
        @Named("percent_off")
        public var percent: Double? = nil
        public var valid: Bool
    }
}
