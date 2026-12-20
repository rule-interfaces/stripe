#if JS
    public import Stripe

    extension Stripe.JS {
        public struct Card: Sendable, Hashable {
            public var key: String
            public var field: String
            public var failure: String
            public var mode: Mode

            public init(key: String, field: String, failure: String, mode: Mode) {
                self.key = key
                self.field = field
                self.failure = failure
                self.mode = mode
            }
        }
    }
#endif
