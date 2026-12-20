public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Lines: JSON.Coded, Hashable, Sendable {
        public var data: [Line]
        public var hasMore: Bool

        public init(data: [Line], hasMore: Bool = false) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
