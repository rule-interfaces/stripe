public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Account.Create {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Capability: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}
