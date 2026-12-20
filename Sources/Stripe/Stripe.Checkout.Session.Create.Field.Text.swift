public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create.Field {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Text: Form.Coded, JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this member default_value (https://docs.stripe.com/api/checkout/sessions/create).
        public var defaultValue: String?

        public init(defaultValue: String? = nil) {
            self.defaultValue = defaultValue
        }
    }
}
