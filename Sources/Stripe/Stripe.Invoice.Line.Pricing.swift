public import JSON
public import JSON_Macros

extension Stripe.Invoice.Line {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Pricing: JSON.Coded, Hashable, Sendable {
        public var priceDetails: Details?

        public init(priceDetails: Details? = nil) {
            self.priceDetails = priceDetails
        }
    }
}
