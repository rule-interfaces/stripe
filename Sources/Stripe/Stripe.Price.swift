public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Price: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Price>
        public var active: Bool?
        public var currency: Stripe.Currency?
        public var unitAmount: Int64?
        public var product: Stripe.Expandable<Stripe.Product>?
        public var lookupKey: String?
        public var nickname: String?
        public var recurring: Recurring?

        public init(
            id: Stripe.Identifier<Price>,
            active: Bool? = nil,
            currency: Stripe.Currency? = nil,
            unitAmount: Int64? = nil,
            product: Stripe.Expandable<Stripe.Product>? = nil,
            lookupKey: String? = nil,
            nickname: String? = nil,
            recurring: Recurring? = nil
        ) {
            self.id = id
            self.active = active
            self.currency = currency
            self.unitAmount = unitAmount
            self.product = product
            self.lookupKey = lookupKey
            self.nickname = nickname
            self.recurring = recurring
        }
    }
}
