import Coder_Macros
public import Email
import Email_JSON
public import ISO_3166
public import JSON
import JSON_ISO_3166
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Account: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Account>
        public var email: Email.Address?
        public var country: ISO.`3166`.Territory?
        @Named("payouts_enabled")
        public var payable: Bool?
        @Named("details_submitted")
        public var submitted: Bool?
        public var metadata: [String: String]?

        public init(
            id: Stripe.Identifier<Account>,
            email: Email.Address? = nil,
            country: ISO.`3166`.Territory? = nil,
            payable: Bool? = nil,
            submitted: Bool? = nil,
            metadata: [String: String]? = nil
        ) {
            self.id = id
            self.email = email
            self.country = country
            self.payable = payable
            self.submitted = submitted
            self.metadata = metadata
        }
    }
}
