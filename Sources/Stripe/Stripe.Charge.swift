import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Charge: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Charge>
        public var refunded: Bool
        public var disputed: Bool
        @Named("payment_intent")
        public var intent: Stripe.Identifier<Stripe.Payment.Intent>?
        public var amountRefunded: Int64?
        public var currency: Stripe.Currency?
        public var balanceTransaction: Stripe.Expandable<Stripe.Balance.Transaction>?

        public init(
            id: Stripe.Identifier<Charge>,
            refunded: Bool,
            disputed: Bool,
            intent: Stripe.Identifier<Stripe.Payment.Intent>? = nil,
            amountRefunded: Int64? = nil,
            currency: Stripe.Currency? = nil,
            balanceTransaction: Stripe.Expandable<Stripe.Balance.Transaction>? = nil
        ) {
            self.id = id
            self.refunded = refunded
            self.disputed = disputed
            self.intent = intent
            self.amountRefunded = amountRefunded
            self.currency = currency
            self.balanceTransaction = balanceTransaction
        }
    }
}
