import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Payment.Intent {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Confirm: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Named("payment_method")
        public var method: Stripe.Identifier<Stripe.Payment.Method>?

        public init(method: Stripe.Identifier<Stripe.Payment.Method>? = nil) {
            self.method = method
        }
    }
}
