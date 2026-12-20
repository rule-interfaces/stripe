public import Form
public import JSON

extension Stripe.Invoice {
    @frozen public enum Status: String, Hashable, Sendable, CaseIterable {
        case draft
        case open
        case paid
        case uncollectible
        case void
    }
}

extension Stripe.Invoice.Status: JSON.Coded, Form.Coded {}
