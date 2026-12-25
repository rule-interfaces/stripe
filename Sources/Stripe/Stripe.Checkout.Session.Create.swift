import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Stripe.Checkout.Session {
    @Memberwise
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var mode: Mode
        @Named("success_url")
        public var destination: Destination
        @Named("cancel_url")
        public var cancellation: IETF.RFC.`3986`.URI?
        @Absent([])
        public var lineItems: [Item]
        @Absent([:])
        public var metadata: [String: String]
        @Named("billing_address_collection")
        public var address: Collection? = nil
        @Named("tax_id_collection")
        public var tax: Toggle? = nil
        @Absent([])
        public var customFields: [Field] = []
        public var subscriptionData: Subscription?
        @Named("customer_creation")
        public var creation: Creation? = nil
        @Named("invoice_creation")
        public var invoicing: Toggle? = nil
        public var managedPayments: Toggle?
        @Named("customer_email")
        public var email: Email.Address? = nil
    }
}
