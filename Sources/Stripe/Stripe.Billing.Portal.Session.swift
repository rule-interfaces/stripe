public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Billing.Portal {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Session: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Session>
        public var url: IETF.RFC.`3986`.URI
        public var customer: Stripe.Identifier<Stripe.Customer>?
        public var returnURL: IETF.RFC.`3986`.URI?
        public var livemode: Stripe.Mode?
    }
}
