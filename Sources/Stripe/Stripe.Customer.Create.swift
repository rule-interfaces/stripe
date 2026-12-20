import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Customer {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next raw concept
        // REASON: Stripe takes the address as the customer typed it (https://docs.stripe.com/api/customers/create).
        public var email: String?
        public var description: String?
        public var metadata: [String: String]
        public var paymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        public var invoiceSettings: Invoice.Defaults?
        public var balance: Int64?

        // swift-linter:disable:next raw concept
        // REASON: Stripe takes the address as the customer typed it (https://docs.stripe.com/api/customers/create).
        public init(
            email: String? = nil,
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
