public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Payment.Method {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Attach: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var customer: Stripe.Identifier<Stripe.Customer>

        public init(customer: Stripe.Identifier<Stripe.Customer>) {
            self.customer = customer
        }
    }
}
