public import Form
public import JSON

extension Stripe.Account {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case express
        case standard
        case custom
    }
}

extension Stripe.Account.Kind: JSON.Coded, Form.Coded {}
