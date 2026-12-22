public import Stripe

extension Stripe.Customers {
    public static func holding(_ customers: [Stripe.Customer] = []) -> Self {
        Self(
            update: { input throws(Stripe.Failure) in
                guard var customer = customers.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "customer"), .notFound)
                }
                let update = input.update
                if let balance = update.balance { customer.balance = balance }
                if let metadata = update.metadata { customer.metadata = (customer.metadata ?? [:]).merging(metadata) { $1 } }
                if let settings = update.invoiceSettings {
                    var kept = customer.invoiceSettings ?? .init()
                    if let method = settings.defaultPaymentMethod { kept.defaultPaymentMethod = .id(method) }
                    if let fields = settings.customFields { kept.customFields = fields }
                    customer.invoiceSettings = kept
                }
                return customer
            },
            create: { input throws(Stripe.Failure) in
                let customer = input.customer
                return Stripe.Customer(
                    id: Stripe.Identifier("cus_test_" + (input.key?.description ?? "1")),
                    email: customer.email.map(Stripe.Contact.init),
                    balance: customer.balance ?? 0,
                    metadata: customer.metadata,
                    invoiceSettings: .init(
                        defaultPaymentMethod: (customer.invoiceSettings?.defaultPaymentMethod ?? customer.paymentMethod).map { .id($0) },
                        customFields: customer.invoiceSettings?.customFields
                    )
                )
            },
            retrieve: { input throws(Stripe.Failure) in
                guard let customer = customers.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "customer"), .notFound)
                }
                return customer
            }
        )
    }
}
