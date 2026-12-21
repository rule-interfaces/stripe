import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Subscription: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Subscription>
        public var metadata: [String: String]?
        public var status: Status?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var items: Items?
        @Named("cancel_at_period_end")
        public var willCancel: Bool?
        public var discounts: [Stripe.Expandable<Stripe.Discount>]?
        public var created: Int64?
        public var latestInvoice: Stripe.Expandable<Stripe.Invoice>?

        public init(
            id: Stripe.Identifier<Subscription>,
            metadata: [String: String]? = nil,
            status: Status? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            items: Items? = nil,
            willCancel: Bool? = nil,
            discounts: [Stripe.Expandable<Stripe.Discount>]? = nil,
            created: Int64? = nil,
            latestInvoice: Stripe.Expandable<Stripe.Invoice>? = nil
        ) {
            self.id = id
            self.metadata = metadata
            self.status = status
            self.customer = customer
            self.items = items
            self.willCancel = willCancel
            self.discounts = discounts
            self.created = created
            self.latestInvoice = latestInvoice
        }
    }
}

extension Stripe.Subscription {
    public var quantity: Cardinal? {
        guard let items, !items.data.isEmpty else { return nil }
        return items.data.reduce(Cardinal.zero) { total, item in total + (item.quantity ?? 0) }
    }

    public var periodEnd: Int64? {
        items?.data.compactMap(\.currentPeriodEnd).max()
    }
}
