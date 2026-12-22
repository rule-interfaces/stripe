public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Details: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var email: Stripe.Contact?
        public var name: String?

        public init(email: Stripe.Contact? = nil, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
