public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Payments: JSON.Coded, Hashable, Sendable {
        public var data: [Stripe.Invoice.Payment]

        public init(data: [Stripe.Invoice.Payment]) {
            self.data = data
        }
    }
}
