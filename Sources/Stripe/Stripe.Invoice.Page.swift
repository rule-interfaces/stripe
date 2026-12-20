import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var customer: Stripe.Identifier<Stripe.Customer>?
        public var subscription: Stripe.Identifier<Stripe.Subscription>?
        public var status: Status?
        public var limit: Cardinal?
        public var startingAfter: Stripe.Identifier<Stripe.Invoice>?

        public init(
            customer: Stripe.Identifier<Stripe.Customer>? = nil,
            subscription: Stripe.Identifier<Stripe.Subscription>? = nil,
            status: Status? = nil,
            limit: Cardinal? = nil,
            startingAfter: Stripe.Identifier<Stripe.Invoice>? = nil
        ) {
            self.customer = customer
            self.subscription = subscription
            self.status = status
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension Stripe.Invoice.Page: Stripe.Paging {
    public func after(_ id: Stripe.Identifier<Stripe.Invoice>) -> Self {
        Self(customer: customer, subscription: subscription, status: status, limit: limit, startingAfter: id)
    }
}
