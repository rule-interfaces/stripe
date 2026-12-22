import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Payment.Intent {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var amount: Int64
        public var currency: Stripe.Currency
        public var customer: Stripe.Identifier<Stripe.Customer>?
        public var description: String?
        public var metadata: [String: String]
        public var receiptEmail: Email.Address?
        @Named("payment_method")
        public var method: Stripe.Identifier<Stripe.Payment.Method>?
        public var statementDescriptorSuffix: String?
        public var confirm: Bool?
        @Named("payment_method_types")
        @Absent([])
        public var types: [Stripe.Payment.Method.Kind]

        public init(
            amount: Int64,
            currency: Stripe.Currency,
            customer: Stripe.Identifier<Stripe.Customer>? = nil,
            description: String? = nil,
            metadata: [String: String] = [:],
            receiptEmail: Email.Address? = nil,
            method: Stripe.Identifier<Stripe.Payment.Method>? = nil,
            statementDescriptorSuffix: String? = nil,
            confirm: Bool? = nil,
            types: [Stripe.Payment.Method.Kind] = []
        ) {
            self.amount = amount
            self.currency = currency
            self.customer = customer
            self.description = description
            self.metadata = metadata
            self.receiptEmail = receiptEmail
            self.method = method
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.confirm = confirm
            self.types = types
        }
    }
}
