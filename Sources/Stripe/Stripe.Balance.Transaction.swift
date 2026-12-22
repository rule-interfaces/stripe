public import JSON
public import JSON_Macros

extension Stripe.Balance {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Transaction: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Transaction>
        public var fee: Int64
        public var currency: Stripe.Currency
        public var exchangeRate: Double?

        public init(id: Stripe.Identifier<Transaction>, fee: Int64, currency: Stripe.Currency, exchangeRate: Double? = nil) {
            self.id = id
            self.fee = fee
            self.currency = currency
            self.exchangeRate = exchangeRate
        }
    }
}
