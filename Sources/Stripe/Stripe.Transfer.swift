import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Transfer: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Transfer>
        public var amount: Int64
        public var currency: Stripe.Currency
        public var destination: Stripe.Identifier<Stripe.Account>?
        @Named("transfer_group")
        public var group: String?
        public var created: Int64?
        public var livemode: Stripe.Mode?
        public var reversed: Bool?
        public var metadata: [String: String]?

        public init(
            id: Stripe.Identifier<Transfer>,
            amount: Int64,
            currency: Stripe.Currency,
            destination: Stripe.Identifier<Stripe.Account>? = nil,
            group: String? = nil,
            created: Int64? = nil,
            livemode: Stripe.Mode? = nil,
            reversed: Bool? = nil,
            metadata: [String: String]? = nil
        ) {
            self.id = id
            self.amount = amount
            self.currency = currency
            self.destination = destination
            self.group = group
            self.created = created
            self.livemode = livemode
            self.reversed = reversed
            self.metadata = metadata
        }
    }
}
