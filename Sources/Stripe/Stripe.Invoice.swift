import Coder_Macros
public import IETF_RFC_3986
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe {
    @Memberwise
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Invoice: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Invoice>
        @Named("amount_paid")
        public var paid: Int64
        public var currency: Stripe.Currency
        @Named("total_excluding_tax")
        public var net: Int64? = nil
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var parent: Parent?
        @Named("subscription_details")
        public var details: Details? = nil
        public var customer: Stripe.Expandable<Stripe.Customer>?
        public var number: String?
        public var status: Status?
        public var total: Int64?
        @Named("amount_due")
        public var due: Int64? = nil
        public var created: Int64?
        @Named("period_start")
        public var start: Int64? = nil
        @Named("period_end")
        public var end: Int64? = nil
        public var lines: Lines?
        @Named("hosted_invoice_url")
        public var page: IETF.RFC.`3986`.URI? = nil
        @Named("invoice_pdf")
        public var pdf: IETF.RFC.`3986`.URI? = nil
        public var confirmationSecret: Confirmation?
        public var payments: Payments?
    }
}
