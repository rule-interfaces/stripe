public import JSON
public import JSON_Macros

extension Stripe.Customer.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Settings: JSON.Coded, Hashable, Sendable {
        public var defaultPaymentMethod: Stripe.Expandable<Stripe.Payment.Method>?
        public var customFields: [Field]?

        public init(defaultPaymentMethod: Stripe.Expandable<Stripe.Payment.Method>? = nil, customFields: [Field]? = nil) {
            self.defaultPaymentMethod = defaultPaymentMethod
            self.customFields = customFields
        }
    }
}
