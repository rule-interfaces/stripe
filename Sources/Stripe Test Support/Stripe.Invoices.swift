public import Stripe

extension Stripe.Invoices {
    public static func holding(_ invoices: [Stripe.Invoice] = []) -> Self {
        let owner: @Sendable (Stripe.Invoice) -> Stripe.Identifier<Stripe.Subscription>? = { invoice in invoice.parent?.subscriptionDetails?.subscription?.id ?? invoice.subscription?.id }
        return Self(
            list: { input throws(Stripe.Failure) in
                let page = input.page
                let found = invoices.filter { invoice in
                    (page.customer == nil || invoice.customer?.id == page.customer)
                        && (page.subscription == nil || owner(invoice) == page.subscription)
                        && (page.status == nil || invoice.status == page.status)
                }
                let start = page.startingAfter.flatMap { after in found.firstIndex { $0.id == after }.map { $0 + 1 } } ?? 0
                let rest = found[start...]
                let count = Int(clamping: page.limit ?? 10)
                return Stripe.List(data: Array(rest.prefix(count)), hasMore: rest.count > count)
            },
            retrieve: { input throws(Stripe.Failure) in
                guard let invoice = invoices.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "invoice"), .notFound)
                }
                return invoice
            },
            preview: { input throws(Stripe.Failure) in
                let preview = input.preview
                guard
                    let invoice = invoices.first(where: { invoice in
                        invoice.status == .draft || invoice.status == .open
                            ? (preview.subscription.map { owner(invoice) == $0 } ?? true)
                                && (preview.customer.map { invoice.customer?.id == $0 } ?? true)
                            : false
                    })
                else {
                    throw .refused(Stripe.Error(type: "invalid_request_error", code: "invoice_upcoming_none", message: "No upcoming invoices"), .notFound)
                }
                return invoice
            },
            pay: { input throws(Stripe.Failure) in
                guard var invoice = invoices.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "invoice"), .notFound)
                }
                guard invoice.status == .open else {
                    throw .refused(Stripe.Error(type: "invalid_request_error", code: "invoice_not_open", message: "Invoice is not open"), .badRequest)
                }
                invoice.status = .paid
                invoice.amountPaid = invoice.amountDue ?? invoice.total ?? invoice.amountPaid
                return invoice
            }
        )
    }
}
