import Coder_Macros
public import ISO_3166_2
public import JSON
import JSON_ISO_3166
public import JSON_Macros
import Product_Macro

extension Stripe {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Account: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Account>
        public var email: Stripe.Contact?
        public var country: ISO.`3166`.`2`.Territory?
        @Named("payouts_enabled")
        public var payable: Bool? = nil
        @Named("details_submitted")
        public var submitted: Bool? = nil
        public var metadata: [String: String]?
    }
}
