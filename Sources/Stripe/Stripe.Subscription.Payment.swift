public import Form
public import JSON

extension Stripe.Subscription {
    @frozen public enum Payment: String, Hashable, Sendable, CaseIterable {
        // SOURCE: https://docs.stripe.com/api/subscriptions/create, payment_behavior
        case allow = "allow_incomplete"
        case wait = "default_incomplete"
        case refuse = "error_if_incomplete"
        case pend = "pending_if_incomplete"
    }
}

extension Stripe.Subscription.Payment: JSON.Coded, Form.Coded {}
