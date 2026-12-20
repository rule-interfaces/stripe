import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Subscription {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var customer: Stripe.Identifier<Stripe.Customer>
        @Absent([])
        public var items: [Item]
        @Absent([])
        public var discounts: [Stripe.Discount.Grant]
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field default_payment_method (https://docs.stripe.com/api/subscriptions/create).
        public var defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        @Absent([:])
        public var metadata: [String: String]
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields payment_behavior and proration_behavior (https://docs.stripe.com/api/subscriptions/create).
        public var paymentBehavior: Stripe.Subscription.Payment?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields payment_behavior and proration_behavior (https://docs.stripe.com/api/subscriptions/create).
        public var prorationBehavior: Stripe.Subscription.Proration?
        @Absent([])
        public var expand: [Stripe.Subscription.Expansion]

        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields default_payment_method, payment_behavior and proration_behavior (https://docs.stripe.com/api/subscriptions/create).
        public init(
            customer: Stripe.Identifier<Stripe.Customer>,
            items: [Item],
            discounts: [Stripe.Discount.Grant] = [],
            defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil,
            metadata: [String: String] = [:],
            paymentBehavior: Stripe.Subscription.Payment? = nil,
            prorationBehavior: Stripe.Subscription.Proration? = nil,
            expand: [Stripe.Subscription.Expansion] = [.confirmation]
        ) {
            self.customer = customer
            self.items = items
            self.discounts = discounts
            self.defaultPaymentMethod = defaultPaymentMethod
            self.metadata = metadata
            self.paymentBehavior = paymentBehavior
            self.prorationBehavior = prorationBehavior
            self.expand = expand
        }
    }
}
