import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Coupon: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Coupon>
        public var name: String?
        public var duration: Duration
        @Named("duration_in_months")
        public var months: Int64?
        @Named("amount_off")
        public var amount: Int64?
        public var currency: Stripe.Currency?
        @Named("percent_off")
        public var percent: Double?
        public var valid: Bool

        public init(
            id: Stripe.Identifier<Coupon>,
            name: String? = nil,
            duration: Duration,
            months: Int64? = nil,
            amount: Int64? = nil,
            currency: Stripe.Currency? = nil,
            percent: Double? = nil,
            valid: Bool
        ) {
            self.id = id
            self.name = name
            self.duration = duration
            self.months = months
            self.amount = amount
            self.currency = currency
            self.percent = percent
            self.valid = valid
        }
    }
}
