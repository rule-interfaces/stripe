public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Discount: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Discount>
        public var coupon: Stripe.Coupon?
        public var start: Int64?
        public var end: Int64?

        public init(id: Stripe.Identifier<Discount>, coupon: Stripe.Coupon? = nil, start: Int64? = nil, end: Int64? = nil) {
            self.id = id
            self.coupon = coupon
            self.start = start
            self.end = end
        }
    }
}
