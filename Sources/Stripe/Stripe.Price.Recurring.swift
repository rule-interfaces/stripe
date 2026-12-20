public import JSON
public import JSON_Macros

extension Stripe.Price {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Recurring: JSON.Coded, Hashable, Sendable {
        public var interval: Interval
        public var intervalCount: Int64?

        public init(interval: Interval, intervalCount: Int64? = nil) {
            self.interval = interval
            self.intervalCount = intervalCount
        }
    }
}
