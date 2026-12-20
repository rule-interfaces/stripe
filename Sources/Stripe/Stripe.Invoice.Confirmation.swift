public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Confirmation: JSON.Coded, Hashable, Sendable {
        public var clientSecret: String
        public var type: String?

        public init(clientSecret: String, type: String? = nil) {
            self.clientSecret = clientSecret
            self.type = type
        }
    }
}
