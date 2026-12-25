import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Subscription {
    @Memberwise
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var customer: Stripe.Identifier<Stripe.Customer>
        @Absent([])
        public var items: [Item]
        @Absent([])
        public var discounts: [Stripe.Discount.Grant] = []
        public var defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        @Absent([:])
        public var metadata: [String: String] = [:]
        @Named("payment_behavior")
        public var payment: Stripe.Subscription.Payment? = nil
        @Named("proration_behavior")
        public var proration: Stripe.Subscription.Proration? = nil
        @Absent([])
        public var expand: [Stripe.Subscription.Expansion] = [.confirmation]
    }
}
