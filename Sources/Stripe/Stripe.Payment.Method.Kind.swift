public import Form
public import JSON

extension Stripe.Payment.Method {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case card
    }
}

extension Stripe.Payment.Method.Kind: JSON.Coded, Form.Coded {}
