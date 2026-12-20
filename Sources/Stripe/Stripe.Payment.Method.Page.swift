public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Payment.Method {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var type: Kind
        public var limit: Cardinal?
        public var startingAfter: Stripe.Identifier<Stripe.Payment.Method>?

        public init(type: Kind = .card, limit: Cardinal? = nil, startingAfter: Stripe.Identifier<Stripe.Payment.Method>? = nil) {
            self.type = type
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension Stripe.Payment.Method.Page: Stripe.Paging {
    public func after(_ id: Stripe.Identifier<Stripe.Payment.Method>) -> Self {
        Self(type: type, limit: limit, startingAfter: id)
    }
}
