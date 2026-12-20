import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Coupon: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Coupon>
        public var name: String?
        public var duration: Duration
        public var durationInMonths: Int64?
        public var amountOff: Int64?
        public var currency: Stripe.Currency?
        public var percentOff: Double?
        public var valid: Bool

        public init(
            id: Stripe.Identifier<Coupon>,
            name: String? = nil,
            duration: Duration,
            durationInMonths: Int64? = nil,
            amountOff: Int64? = nil,
            currency: Stripe.Currency? = nil,
            percentOff: Double? = nil,
            valid: Bool
        ) {
            self.id = id
            self.name = name
            self.duration = duration
            self.durationInMonths = durationInMonths
            self.amountOff = amountOff
            self.currency = currency
            self.percentOff = percentOff
            self.valid = valid
        }
    }
}
