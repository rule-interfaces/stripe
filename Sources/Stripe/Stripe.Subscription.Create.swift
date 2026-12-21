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
        public var defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>?
        @Absent([:])
        public var metadata: [String: String]
        @Named("payment_behavior")
        public var payment: Stripe.Subscription.Payment?
        @Named("proration_behavior")
        public var proration: Stripe.Subscription.Proration?
        @Absent([])
        public var expand: [Stripe.Subscription.Expansion]

        public init(
            customer: Stripe.Identifier<Stripe.Customer>,
            items: [Item],
            discounts: [Stripe.Discount.Grant] = [],
            defaultPaymentMethod: Stripe.Identifier<Stripe.Payment.Method>? = nil,
            metadata: [String: String] = [:],
            payment: Stripe.Subscription.Payment? = nil,
            proration: Stripe.Subscription.Proration? = nil,
            expand: [Stripe.Subscription.Expansion] = [.confirmation]
        ) {
            self.customer = customer
            self.items = items
            self.discounts = discounts
            self.defaultPaymentMethod = defaultPaymentMethod
            self.metadata = metadata
            self.payment = payment
            self.proration = proration
            self.expand = expand
        }
    }
}
