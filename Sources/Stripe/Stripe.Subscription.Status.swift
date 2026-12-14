public import JSON

extension Stripe.Subscription {
    @frozen public enum Status: String, Hashable, Sendable, CaseIterable {
        case incomplete
        case expired = "incomplete_expired"
        case trialing
        case active
        case overdue = "past_due"
        case canceled
        case unpaid
        case paused
    }
}

extension Stripe.Subscription.Status: JSON.Coded {}

extension Stripe.Subscription.Status {
    public var isActive: Bool {
        self == .active || self == .trialing
    }
}
