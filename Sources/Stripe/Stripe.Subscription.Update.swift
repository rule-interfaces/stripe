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
    @frozen public struct Update: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Absent([])
        public var items: [Item] = []
        @Named("proration_behavior")
        public var proration: Stripe.Subscription.Proration? = nil
        @Named("payment_behavior")
        public var payment: Stripe.Subscription.Payment? = nil
        @Named("cancel_at_period_end")
        public var willCancel: Bool? = nil
        @Absent([])
        public var discounts: [Stripe.Discount.Grant] = []
        public var defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        public var metadata: [String: String]?
        @Absent([])
        public var expand: [Stripe.Subscription.Expansion] = []
    }
}
