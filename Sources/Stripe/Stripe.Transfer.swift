import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Transfer: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Transfer>
        public var amount: Int64
        public var currency: Stripe.Currency
        public var destination: Stripe.Identifier<Stripe.Account>?
        @Named("transfer_group")
        public var group: String? = nil
        public var created: Int64?
        public var livemode: Stripe.Mode?
        public var reversed: Bool?
        public var metadata: [String: String]?
    }
}
