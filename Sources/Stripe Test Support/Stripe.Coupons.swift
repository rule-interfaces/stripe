public import Stripe

extension Stripe.Coupons {
    public static func holding(_ coupons: [Stripe.Coupon] = []) -> Self {
        Self(retrieve: { input throws(Stripe.Failure) in
            guard let coupon = coupons.first(where: { $0.id == input.id }) else {
                throw .refused(Stripe.Error.missing(input.id.description, kind: "coupon"), .notFound)
            }
            return coupon
        })
    }
}
