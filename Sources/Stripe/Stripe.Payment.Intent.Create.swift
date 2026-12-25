import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Payment.Intent {
    @Memberwise
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var amount: Int64
        public var currency: Stripe.Currency
        public var customer: Stripe.Identifier<Stripe.Customer>?
        public var description: String?
        public var metadata: [String: String] = [:]
        public var receiptEmail: Email.Address?
        @Named("payment_method")
        public var method: Stripe.Identifier<Stripe.Payment.Method>? = nil
        public var statementDescriptorSuffix: String?
        public var confirm: Bool?
        @Named("payment_method_types")
        @Absent([])
        public var types: [Stripe.Payment.Method.Kind] = []
    }
}
