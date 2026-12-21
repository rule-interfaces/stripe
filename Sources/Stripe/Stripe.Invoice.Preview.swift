import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Preview: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var customer: Stripe.Identifier<Stripe.Customer>?
        public var subscription: Stripe.Identifier<Stripe.Subscription>?
        @Named("subscription_details")
        public var change: Change?

        public init(
            customer: Stripe.Identifier<Stripe.Customer>? = nil,
            subscription: Stripe.Identifier<Stripe.Subscription>? = nil,
            change: Change? = nil
        ) {
            self.customer = customer
            self.subscription = subscription
            self.change = change
        }
    }
}
