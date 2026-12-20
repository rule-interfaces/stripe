import Coder_Macros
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
        // swift-linter:disable:next raw concept
        // REASON: Stripe takes the address as the customer typed it (https://docs.stripe.com/api/payment_intents/create).
        public var receiptEmail: String?
        public var paymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        public var statementDescriptorSuffix: String?
        public var confirm: Bool?

        // swift-linter:disable:next raw concept
        // REASON: Stripe takes the address as the customer typed it (https://docs.stripe.com/api/payment_intents/create).
        public init(
            amount: Int64,
            currency: Stripe.Currency,
            customer: Stripe.Identifier<Stripe.Customer>? = nil,
            description: String? = nil,
            metadata: [String: String] = [:],
            receiptEmail: String? = nil,
            paymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil,
            statementDescriptorSuffix: String? = nil,
            confirm: Bool? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.customer = customer
            self.description = description
            self.metadata = metadata
            self.receiptEmail = receiptEmail
            self.paymentMethod = paymentMethod
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.confirm = confirm
        }
    }
}
