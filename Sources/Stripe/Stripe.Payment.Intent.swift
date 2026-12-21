import Coder_Macros
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Stripe.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Intent: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Intent>
        public var latestCharge: Stripe.Expandable<Stripe.Charge>?
        public var status: Status?
        public var clientSecret: String?
        public var amount: Int64?
        public var currency: Stripe.Currency?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var description: String?
        public var metadata: [String: String]?
        @Named("payment_method")
        public var method: Stripe.Expandable<Stripe.Payment.Method>?
        public var receiptEmail: Email.Address?
        public var statementDescriptorSuffix: String?
        public var created: Int64?
        public var livemode: Stripe.Mode?

        public init(
            id: Stripe.Identifier<Intent>,
            latestCharge: Stripe.Expandable<Stripe.Charge>? = nil,
            status: Status? = nil,
            clientSecret: String? = nil,
            amount: Int64? = nil,
            currency: Stripe.Currency? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            method: Stripe.Expandable<Stripe.Payment.Method>? = nil,
            receiptEmail: Email.Address? = nil,
            statementDescriptorSuffix: String? = nil,
            created: Int64? = nil,
            livemode: Stripe.Mode? = nil
        ) {
            self.id = id
            self.latestCharge = latestCharge
            self.status = status
            self.clientSecret = clientSecret
            self.amount = amount
            self.currency = currency
            self.customer = customer
            self.description = description
            self.metadata = metadata
            self.method = method
            self.receiptEmail = receiptEmail
            self.statementDescriptorSuffix = statementDescriptorSuffix
            self.created = created
            self.livemode = livemode
        }
    }
}
