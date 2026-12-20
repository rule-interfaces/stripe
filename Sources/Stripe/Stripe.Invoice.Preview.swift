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
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field subscription_details (https://docs.stripe.com/api/invoices/create_preview).
        public var subscriptionDetails: Change?

        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field subscription_details (https://docs.stripe.com/api/invoices/create_preview).
        public init(
            customer: Stripe.Identifier<Stripe.Customer>? = nil,
            subscription: Stripe.Identifier<Stripe.Subscription>? = nil,
            subscriptionDetails: Change? = nil
        ) {
            self.customer = customer
            self.subscription = subscription
            self.subscriptionDetails = subscriptionDetails
        }
    }
}
