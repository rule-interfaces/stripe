import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Customer {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var email: Email.Address?
        public var description: String?
        public var metadata: [String: String]
        public var paymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        public var invoiceSettings: Invoice.Defaults?
        public var balance: Int64?

        public init(
            email: Email.Address? = nil,
            description: String? = nil,
            metadata: [String: String] = [:],
            paymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil,
            invoiceSettings: Invoice.Defaults? = nil,
            balance: Int64? = nil
        ) {
            self.email = email
            self.description = description
            self.metadata = metadata
            self.paymentMethod = paymentMethod
            self.invoiceSettings = invoiceSettings
            self.balance = balance
        }
    }
}
