public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Payment: JSON.Coded, Hashable, Sendable {
        public var status: String?
        public var payment: Source?

        public init(status: String? = nil, payment: Source? = nil) {
            self.status = status
            self.payment = payment
        }
    }
}
