import Coder_Macros
public import IETF_RFC_3986
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Invoice: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Invoice>
        public var amountPaid: Int64
        public var currency: Stripe.Currency
        public var totalExcludingTax: Int64?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var parent: Parent?
        @Named("subscription_details")
        public var details: Details?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var number: String?
        public var status: Status?
        public var total: Int64?
        public var amountDue: Int64?
        public var created: Int64?
        public var periodStart: Int64?
        public var periodEnd: Int64?
        public var lines: Lines?
        @Named("hosted_invoice_url")
        public var page: IETF.RFC.`3986`.URI?
        @Named("invoice_pdf")
        public var pdf: IETF.RFC.`3986`.URI?
        public var confirmationSecret: Confirmation?

        public init(
            id: Stripe.Identifier<Invoice>,
            amountPaid: Int64,
            currency: Stripe.Currency,
            totalExcludingTax: Int64? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            parent: Parent? = nil,
            details: Details? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            number: String? = nil,
            status: Status? = nil,
            total: Int64? = nil,
            amountDue: Int64? = nil,
            created: Int64? = nil,
            periodStart: Int64? = nil,
            periodEnd: Int64? = nil,
            lines: Lines? = nil,
            page: IETF.RFC.`3986`.URI? = nil,
            pdf: IETF.RFC.`3986`.URI? = nil,
            confirmationSecret: Confirmation? = nil
        ) {
            self.id = id
            self.amountPaid = amountPaid
            self.currency = currency
            self.totalExcludingTax = totalExcludingTax
            self.subscription = subscription
            self.parent = parent
            self.details = details
            self.customer = customer
            self.number = number
            self.status = status
            self.total = total
            self.amountDue = amountDue
            self.created = created
            self.periodStart = periodStart
            self.periodEnd = periodEnd
            self.lines = lines
            self.page = page
            self.pdf = pdf
            self.confirmationSecret = confirmationSecret
        }
    }
}
