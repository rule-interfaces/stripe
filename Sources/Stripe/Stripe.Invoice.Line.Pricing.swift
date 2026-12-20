public import JSON
public import JSON_Macros

extension Stripe.Invoice.Line {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Pricing: JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field price_details (https://docs.stripe.com/api/invoice-line-item/object).
        public var priceDetails: Details?

        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field price_details (https://docs.stripe.com/api/invoice-line-item/object).
        public init(priceDetails: Details? = nil) {
            self.priceDetails = priceDetails
        }
    }
}
