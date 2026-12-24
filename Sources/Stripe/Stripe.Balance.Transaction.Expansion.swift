public import Form
public import JSON

extension Stripe.Balance.Transaction {
    @frozen public enum Expansion: String, Hashable, Sendable, CaseIterable {
        case source
    }
}

extension Stripe.Balance.Transaction.Expansion: JSON.Coded, Form.Coded {}
