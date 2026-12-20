public import Form
public import JSON

extension Stripe.Subscription {
    @frozen public enum Proration: String, Hashable, Sendable, CaseIterable {
        case invoice = "always_invoice"
        case create = "create_prorations"
        case none
    }
}

extension Stripe.Subscription.Proration: JSON.Coded, Form.Coded {}
