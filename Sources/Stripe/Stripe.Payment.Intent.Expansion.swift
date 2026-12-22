public import Form
public import JSON

extension Stripe.Payment.Intent {
    @frozen public enum Expansion: String, Hashable, Sendable, CaseIterable {
        case balance = "latest_charge.balance_transaction"
    }
}

extension Stripe.Payment.Intent.Expansion: JSON.Coded, Form.Coded {}
