import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Customer {
    @Memberwise
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var email: Email.Address? = nil
        public var description: String?
        public var metadata: [String: String] = [:]
        public var paymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        public var invoiceSettings: Invoice.Defaults?
        public var balance: Int64?
    }
}
