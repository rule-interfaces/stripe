import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Transfer {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var amount: Int64
        public var currency: Stripe.Currency
        public var destination: Stripe.Identifier<Stripe.Account>
        @Named("transfer_group")
        public var group: String?
        public var description: String?
        public var metadata: [String: String]

        public init(
            amount: Int64,
            currency: Stripe.Currency,
            destination: Stripe.Identifier<Stripe.Account>,
            group: String? = nil,
            description: String? = nil,
            metadata: [String: String] = [:]
        ) {
            self.amount = amount
            self.currency = currency
            self.destination = destination
            self.group = group
            self.description = description
            self.metadata = metadata
        }
    }
}
