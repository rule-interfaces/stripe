public import Form
public import JSON

extension Stripe.Invoice {
    @frozen public enum Expansion: String, Hashable, Sendable, CaseIterable {
        case customer
        case confirmation = "confirmation_secret"
    }
}

extension Stripe.Invoice.Expansion: JSON.Coded, Form.Coded {}
