import Coder_Macros
public import IETF_RFC_3986
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Invoice: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Invoice>
        @Named("amount_paid")
        public var paid: Int64
        public var currency: Stripe.Currency
        @Named("total_excluding_tax")
        public var net: Int64?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var parent: Parent?
        @Named("subscription_details")
        public var details: Details?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var number: String?
        public var status: Status?
        public var total: Int64?
        @Named("amount_due")
        public var due: Int64?
        public var created: Int64?
        @Named("period_start")
        public var start: Int64?
        @Named("period_end")
        public var end: Int64?
        public var lines: Lines?
        @Named("hosted_invoice_url")
        public var page: IETF.RFC.`3986`.URI?
        @Named("invoice_pdf")
        public var pdf: IETF.RFC.`3986`.URI?
        public var confirmationSecret: Confirmation?
        public var payments: Payments?

        public init(
            id: Stripe.Identifier<Invoice>,
            paid: Int64,
            currency: Stripe.Currency,
            net: Int64? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            parent: Parent? = nil,
            details: Details? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            number: String? = nil,
            status: Status? = nil,
            total: Int64? = nil,
            due: Int64? = nil,
            created: Int64? = nil,
            start: Int64? = nil,
            end: Int64? = nil,
            lines: Lines? = nil,
            page: IETF.RFC.`3986`.URI? = nil,
            pdf: IETF.RFC.`3986`.URI? = nil,
            confirmationSecret: Confirmation? = nil,
            payments: Payments? = nil
        ) {
            self.id = id
            self.paid = paid
            self.currency = currency
            self.net = net
            self.subscription = subscription
            self.parent = parent
            self.details = details
            self.customer = customer
            self.number = number
            self.status = status
            self.total = total
            self.due = due
            self.created = created
            self.start = start
            self.end = end
            self.lines = lines
            self.page = page
            self.pdf = pdf
            self.confirmationSecret = confirmationSecret
            self.payments = payments
        }
    }
}
