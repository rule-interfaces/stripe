public import Form
public import JSON

extension Stripe.Subscription {
    @frozen public enum Expansion: String, Hashable, Sendable, CaseIterable {
        case customer
        case discounts
        case latestInvoice = "latest_invoice"
        case confirmation = "latest_invoice.confirmation_secret"
    }
}

extension Stripe.Subscription.Expansion: JSON.Coded, Form.Coded {}
