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
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields proration_behavior and proration_date (https://docs.stripe.com/api/invoices/create_preview).
        public var prorationBehavior: Stripe.Subscription.Proration?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields proration_behavior and proration_date (https://docs.stripe.com/api/invoices/create_preview).
        public var prorationDate: Int64?
        public var cancelAtPeriodEnd: Bool?

        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields proration_behavior and proration_date (https://docs.stripe.com/api/invoices/create_preview).
        public init(
            items: [Stripe.Subscription.Update.Item] = [],
            prorationBehavior: Stripe.Subscription.Proration? = nil,
            prorationDate: Int64? = nil,
            cancelAtPeriodEnd: Bool? = nil
        ) {
            self.items = items
            self.prorationBehavior = prorationBehavior
            self.prorationDate = prorationDate
            self.cancelAtPeriodEnd = cancelAtPeriodEnd
        }
    }
}
