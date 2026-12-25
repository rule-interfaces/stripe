import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Payment {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Intent: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Intent>
        public var latestCharge: Stripe.Expandable<Stripe.Charge>?
        public var status: Status?
        public var clientSecret: String?
        public var amount: Int64?
        public var currency: Stripe.Currency?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var description: String?
        public var metadata: [String: String]?
        @Named("payment_method")
        public var method: Stripe.Expandable<Stripe.Payment.Method>? = nil
        public var receiptEmail: Stripe.Contact?
        public var statementDescriptorSuffix: String?
        public var created: Int64?
        public var livemode: Stripe.Mode?
    }
}
