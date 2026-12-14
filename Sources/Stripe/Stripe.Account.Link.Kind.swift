public import Form
public import JSON

extension Stripe.Account.Link {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case onboarding = "account_onboarding"
        case update = "account_update"
    }
}

extension Stripe.Account.Link.Kind: JSON.Coded, Form.Coded {}
