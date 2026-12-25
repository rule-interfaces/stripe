import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Charge: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Charge>
        public var refunded: Bool
        public var disputed: Bool
        @Named("payment_intent")
        public var intent: Stripe.Identifier<Stripe.Payment.Intent>? = nil
        public var amountRefunded: Int64?
        public var currency: Stripe.Currency?
        public var balanceTransaction: Stripe.Expandable<Stripe.Balance.Transaction>?
    }
}
