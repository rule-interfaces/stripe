public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Customer: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Customer>
        public var email: Stripe.Contact?
        public var name: String?
        public var balance: Int64?
        public var metadata: [String: String]?
        public var invoiceSettings: Invoice.Settings?

        public init(
            id: Stripe.Identifier<Customer>,
            email: Stripe.Contact? = nil,
            name: String? = nil,
            balance: Int64? = nil,
            metadata: [String: String]? = nil,
            invoiceSettings: Invoice.Settings? = nil
        ) {
            self.id = id
            self.email = email
            self.name = name
            self.balance = balance
            self.metadata = metadata
            self.invoiceSettings = invoiceSettings
        }
    }
}
