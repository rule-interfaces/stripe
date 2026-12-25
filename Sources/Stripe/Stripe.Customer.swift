public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Customer: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Customer>
        public var email: Stripe.Contact?
        public var name: String?
        public var balance: Int64?
        public var metadata: [String: String]?
        public var invoiceSettings: Invoice.Settings?
    }
}
