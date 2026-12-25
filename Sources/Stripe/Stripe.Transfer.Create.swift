import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Transfer {
    @Memberwise
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var amount: Int64
        public var currency: Stripe.Currency
        public var destination: Stripe.Identifier<Stripe.Account>
        @Named("transfer_group")
        public var group: String? = nil
        public var description: String?
        public var metadata: [String: String] = [:]
    }
}
