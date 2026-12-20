public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Customer.Invoice {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Defaults: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        public var customFields: [Field]?

        public init(defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil, customFields: [Field]? = nil) {
            self.defaultPaymentMethod = defaultPaymentMethod
            self.customFields = customFields
        }
    }
}
