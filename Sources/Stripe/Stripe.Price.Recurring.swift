import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Price {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Recurring: JSON.Coded, Hashable, Sendable {
        public var interval: Interval
        @Named("interval_count")
        public var count: Int64?

        public init(interval: Interval, count: Int64? = nil) {
            self.interval = interval
            self.count = count
        }
    }
}
