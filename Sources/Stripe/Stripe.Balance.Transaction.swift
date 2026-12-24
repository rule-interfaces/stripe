public import JSON
public import JSON_Macros

extension Stripe.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Transaction: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Transaction>
        public var type: Kind
        public var amount: Int64
        public var fee: Int64
        public var net: Int64
        public var currency: Stripe.Currency
        public var created: Int64
        public var description: String?
        public var source: Source?
        public var exchangeRate: Double?

        public init(
            id: Stripe.Identifier<Transaction>,
            type: Kind,
            amount: Int64,
            fee: Int64,
            net: Int64,
            currency: Stripe.Currency,
            created: Int64,
            description: String? = nil,
            source: Source? = nil,
            exchangeRate: Double? = nil
        ) {
            self.id = id
            self.type = type
            self.amount = amount
            self.fee = fee
            self.net = net
            self.currency = currency
            self.created = created
            self.description = description
            self.source = source
            self.exchangeRate = exchangeRate
        }
    }
}
