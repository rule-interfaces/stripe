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
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields proration_behavior and payment_behavior (https://docs.stripe.com/api/subscriptions/update).
        public var prorationBehavior: Stripe.Subscription.Proration?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields proration_behavior and payment_behavior (https://docs.stripe.com/api/subscriptions/update).
        public var paymentBehavior: Stripe.Subscription.Payment?
        public var cancelAtPeriodEnd: Bool?
        @Absent([])
        public var discounts: [Stripe.Discount.Grant]
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field default_payment_method (https://docs.stripe.com/api/subscriptions/update).
        public var defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        public var metadata: [String: String]?
        @Absent([])
        public var expand: [Stripe.Subscription.Expansion]

        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields proration_behavior, payment_behavior and default_payment_method (https://docs.stripe.com/api/subscriptions/update).
        public init(
            items: [Item] = [],
            prorationBehavior: Stripe.Subscription.Proration? = nil,
            paymentBehavior: Stripe.Subscription.Payment? = nil,
            cancelAtPeriodEnd: Bool? = nil,
            discounts: [Stripe.Discount.Grant] = [],
            defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil,
            metadata: [String: String]? = nil,
            expand: [Stripe.Subscription.Expansion] = []
        ) {
            self.items = items
            self.prorationBehavior = prorationBehavior
            self.paymentBehavior = paymentBehavior
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
            self.discounts = discounts
            self.defaultPaymentMethod = defaultPaymentMethod
            self.metadata = metadata
            self.expand = expand
        }
    }
}
