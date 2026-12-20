public import JSON

extension Stripe.Coupon {
    @frozen public enum Duration: String, Hashable, Sendable, CaseIterable {
        case forever
        case once
        case repeating
    }
}

extension Stripe.Coupon.Duration: JSON.Coded {}
