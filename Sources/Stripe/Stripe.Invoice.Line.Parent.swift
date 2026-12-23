public import JSON
public import JSON_Macros

extension Stripe.Invoice.Line {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Parent: JSON.Coded, Hashable, Sendable {
        public var subscriptionItemDetails: Details?

        public init(subscriptionItemDetails: Details? = nil) {
            self.subscriptionItemDetails = subscriptionItemDetails
        }
    }
}
