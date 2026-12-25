public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Price: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Price>
        public var active: Bool?
        public var currency: Stripe.Currency?
        public var unitAmount: Int64?
        public var product: Stripe.Expandable<Stripe.Product>?
        public var lookupKey: String?
        public var nickname: String?
        public var recurring: Recurring?
    }
}
