public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Balance {
    @Memberwise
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
    }
}
