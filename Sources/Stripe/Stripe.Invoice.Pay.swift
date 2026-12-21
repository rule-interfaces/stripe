public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Pay: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var paymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        public var offSession: Bool?

        public init(paymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil, offSession: Bool? = nil) {
            self.paymentMethod = paymentMethod
            self.offSession = offSession
        }
    }
}
