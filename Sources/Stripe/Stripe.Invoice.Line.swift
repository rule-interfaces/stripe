import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Invoice {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Line: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Line>
        public var amount: Int64
        public var currency: Stripe.Currency?
        public var description: String?
        public var quantity: Cardinal?
        public var period: Period?
        public var pricing: Pricing?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var parent: Parent?
    }
}
