public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Account.Create {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Capabilities: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var transfers: Capability?

        public init(transfers: Capability? = nil) {
            self.transfers = transfers
        }
    }
}
