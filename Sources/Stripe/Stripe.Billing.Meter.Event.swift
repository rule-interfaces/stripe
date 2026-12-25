import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Billing.Meter {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Event: JSON.Coded, Hashable, Sendable, Identifiable {
        public var identifier: Stripe.Identifier<Event>
        @Named("event_name")
        public var name: String
        public var payload: [String: String]
        public var timestamp: Int64
        public var created: Int64
        public var livemode: Stripe.Mode
    }
}

extension Stripe.Billing.Meter.Event {
    public var id: Stripe.Identifier<Self> { identifier }
}
