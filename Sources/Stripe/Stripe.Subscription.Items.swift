public import JSON
public import JSON_Macros

extension Stripe.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Items: JSON.Coded, Hashable, Sendable {
        public var data: [Item]
        public var hasMore: Bool

        public init(data: [Item], hasMore: Bool = false) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
