public import JSON
public import JSON_Macros

extension Stripe.Invoice.Line {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Period: JSON.Coded, Hashable, Sendable {
        public var start: Int64
        public var end: Int64

        public init(start: Int64, end: Int64) {
            self.start = start
            self.end = end
        }
    }
}
