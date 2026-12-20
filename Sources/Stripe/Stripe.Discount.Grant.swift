public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Discount {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Grant: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var coupon: Stripe.Identifier<Stripe.Coupon>?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field promotion_code (https://docs.stripe.com/api/subscriptions/create).
        public var promotionCode: String?
        public var discount: Stripe.Identifier<Stripe.Discount>?

        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field promotion_code (https://docs.stripe.com/api/subscriptions/create).
        public init(
            coupon: Stripe.Identifier<Stripe.Coupon>? = nil,
            promotionCode: String? = nil,
            discount: Stripe.Identifier<Stripe.Discount>? = nil
        ) {
            self.coupon = coupon
            self.promotionCode = promotionCode
            self.discount = discount
        }
    }
}
