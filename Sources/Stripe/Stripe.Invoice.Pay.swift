public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Pay: Form.Coded, JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields payment_method and off_session (https://docs.stripe.com/api/invoices/pay).
        public var paymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields payment_method and off_session (https://docs.stripe.com/api/invoices/pay).
        public var offSession: Bool?

        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields payment_method and off_session (https://docs.stripe.com/api/invoices/pay).
        public init(paymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil, offSession: Bool? = nil) {
            self.paymentMethod = paymentMethod
            self.offSession = offSession
        }
    }
}
