import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Checkout.Session {
    @Memberwise
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var limit: Cardinal? = nil
        public var startingAfter: Stripe.Checkout.Session.ID?
        public var customerDetails: Details?
        public var status: Status?
        public var paymentIntent: Stripe.Identifier<Stripe.Payment.Intent>?
        @Absent([])
        public var expand: [Stripe.Each<Expansion>] = []
    }
}
