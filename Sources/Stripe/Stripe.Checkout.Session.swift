import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Session: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: ID
        public var created: Int64
        public var livemode: Stripe.Mode
        public var mode: Mode
        public var status: Status?
        public var url: IETF.RFC.`3986`.URI?
        public var metadata: [String: String]?
        @Named("client_reference_id")
        public var reference: String?
        @Named("payment_status")
        public var payment: Paid?
        @Named("payment_link")
        public var link: Stripe.Expandable<Stripe.Payment.Link>?
        @Named("payment_intent")
        public var intent: Stripe.Expandable<Stripe.Payment.Intent>?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        @Named("customer_details")
        public var details: Details?
        public var amountTotal: Int64?
        @Named("total_details")
        public var totals: Totals?
        public var currency: Stripe.Currency?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        @Absent([])
        public var customFields: [Field]

        public init(
            id: ID,
            created: Int64,
            livemode: Stripe.Mode,
            mode: Mode,
            status: Status?,
            url: IETF.RFC.`3986`.URI?,
            metadata: [String: String]?,
            reference: String? = nil,
            payment: Paid? = nil,
            link: Stripe.Expandable<Stripe.Payment.Link>? = nil,
            intent: Stripe.Expandable<Stripe.Payment.Intent>? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            details: Details? = nil,
            amountTotal: Int64? = nil,
            totals: Totals? = nil,
            currency: Stripe.Currency? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            customFields: [Field] = []
        ) {
            self.id = id
            self.created = created
            self.livemode = livemode
            self.mode = mode
            self.status = status
            self.url = url
            self.metadata = metadata
            self.reference = reference
            self.payment = payment
            self.link = link
            self.intent = intent
            self.customer = customer
            self.details = details
            self.amountTotal = amountTotal
            self.totals = totals
            self.currency = currency
            self.subscription = subscription
            self.customFields = customFields
        }
    }
}
