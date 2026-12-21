import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Subscription {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Update: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Absent([])
        public var items: [Item]
        @Named("proration_behavior")
        public var proration: Stripe.Subscription.Proration?
        @Named("payment_behavior")
        public var payment: Stripe.Subscription.Payment?
        @Named("cancel_at_period_end")
        public var willCancel: Bool?
        @Absent([])
        public var discounts: [Stripe.Discount.Grant]
        public var defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        public var metadata: [String: String]?
        @Absent([])
        public var expand: [Stripe.Subscription.Expansion]

        public init(
            items: [Item] = [],
            proration: Stripe.Subscription.Proration? = nil,
            payment: Stripe.Subscription.Payment? = nil,
            willCancel: Bool? = nil,
            discounts: [Stripe.Discount.Grant] = [],
            defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil,
            metadata: [String: String]? = nil,
            expand: [Stripe.Subscription.Expansion] = []
        ) {
            self.items = items
            self.proration = proration
            self.payment = payment
            self.willCancel = willCancel
            self.discounts = discounts
            self.defaultPaymentMethod = defaultPaymentMethod
            self.metadata = metadata
            self.expand = expand
        }
    }
}
