public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Customer.Invoice {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Field: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}
