import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Account {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Named("type")
        public var kind: Stripe.Account.Kind
        public var country: String?
        public var email: String?
        public var capabilities: Capabilities?
        public var metadata: [String: String]

        public init(
            kind: Stripe.Account.Kind = .express,
            country: String? = nil,
            email: String? = nil,
            capabilities: Capabilities? = .init(transfers: .init(requested: true)),
            metadata: [String: String] = [:]
        ) {
            self.kind = kind
            self.country = country
            self.email = email
            self.capabilities = capabilities
            self.metadata = metadata
        }
    }
}
