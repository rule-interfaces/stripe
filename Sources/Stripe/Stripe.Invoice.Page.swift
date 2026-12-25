import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Invoice {
    @Memberwise
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var customer: Stripe.Identifier<Stripe.Customer>? = nil
        public var subscription: Stripe.Identifier<Stripe.Subscription>?
        public var status: Status?
        public var limit: Cardinal?
        public var startingAfter: Stripe.Identifier<Stripe.Invoice>?
    }
}

extension Stripe.Invoice.Page: Stripe.Paging {
    public func after(_ id: Stripe.Identifier<Stripe.Invoice>) -> Self {
        Self(customer: customer, subscription: subscription, status: status, limit: limit, startingAfter: id)
    }
}
