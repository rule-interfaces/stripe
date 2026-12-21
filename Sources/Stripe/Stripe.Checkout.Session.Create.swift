import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session {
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
        public var address: Collection?
        @Named("tax_id_collection")
        public var tax: Toggle?
        @Absent([])
        public var customFields: [Field]
        public var subscriptionData: Subscription?
        @Named("customer_creation")
        public var creation: Creation?
        @Named("invoice_creation")
        public var invoicing: Toggle?
        public var managedPayments: Toggle?
        @Named("customer_email")
        public var email: Email.Address?

        public init(
            mode: Mode,
            destination: Destination,
            cancellation: IETF.RFC.`3986`.URI?,
            lineItems: [Item],
            metadata: [String: String],
            address: Collection? = nil,
            tax: Toggle? = nil,
            customFields: [Field] = [],
            subscriptionData: Subscription? = nil,
            creation: Creation? = nil,
            invoicing: Toggle? = nil,
            managedPayments: Toggle? = nil,
            email: Email.Address? = nil
        ) {
            self.mode = mode
            self.destination = destination
            self.cancellation = cancellation
            self.lineItems = lineItems
            self.metadata = metadata
            self.address = address
            self.tax = tax
            self.customFields = customFields
            self.subscriptionData = subscriptionData
            self.creation = creation
            self.invoicing = invoicing
            self.managedPayments = managedPayments
            self.email = email
        }
    }
}
