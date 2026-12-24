import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_ISO_3166
public import Form_Macros
public import ISO_3166_2
public import JSON
import JSON_ISO_3166
public import JSON_Macros

extension Stripe.Account {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Named("type")
        public var kind: Stripe.Account.Kind
        public var country: ISO.`3166`.`2`.Territory?
        public var email: Email.Address?
        public var capabilities: Capabilities?
        public var metadata: [String: String]

        public init(
            kind: Stripe.Account.Kind = .express,
            country: ISO.`3166`.`2`.Territory? = nil,
            email: Email.Address? = nil,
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
