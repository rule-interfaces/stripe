import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Invoice.Preview {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Change: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Absent([])
        public var items: [Stripe.Subscription.Update.Item]
        @Named("proration_behavior")
        public var proration: Stripe.Subscription.Proration?
        @Named("proration_date")
        public var date: Int64?
        @Named("cancel_at_period_end")
        public var willCancel: Bool?

        public init(
            items: [Stripe.Subscription.Update.Item] = [],
            proration: Stripe.Subscription.Proration? = nil,
            date: Int64? = nil,
            willCancel: Bool? = nil
        ) {
            self.items = items
            self.proration = proration
            self.date = date
            self.willCancel = willCancel
        }
    }
}
