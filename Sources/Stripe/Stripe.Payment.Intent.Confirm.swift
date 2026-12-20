public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Payment.Intent {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Confirm: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var paymentMethod: Stripe.Identifier<Stripe.Payment.Method>?

        public init(paymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil) {
            self.paymentMethod = paymentMethod
        }
    }
}
