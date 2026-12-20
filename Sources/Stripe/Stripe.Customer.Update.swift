public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Customer {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Update: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var invoiceSettings: Invoice.Defaults?
        public var balance: Int64?
        public var metadata: [String: String]?

        public init(invoiceSettings: Invoice.Defaults? = nil, balance: Int64? = nil, metadata: [String: String]? = nil) {
            self.invoiceSettings = invoiceSettings
            self.balance = balance
            self.metadata = metadata
        }
    }
}
