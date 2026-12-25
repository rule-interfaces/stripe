import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Price {
    @Memberwise
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var product: Stripe.Identifier<Stripe.Product>? = nil
        @Absent([])
        public var lookupKeys: [String] = []
        public var active: Bool?
        public var limit: Cardinal?
        public var startingAfter: Stripe.Identifier<Stripe.Price>?
    }
}

extension Stripe.Price.Page: Stripe.Paging {
    public func after(_ id: Stripe.Identifier<Stripe.Price>) -> Self {
        Self(product: product, lookupKeys: lookupKeys, active: active, limit: limit, startingAfter: id)
    }
}
