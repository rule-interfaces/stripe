public import Stripe

extension Stripe.Subscriptions {
    public static func holding(_ subscriptions: [Stripe.Subscription], prices: [Stripe.Price] = []) -> Self {
        let priced = Dictionary(prices.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        return Self(
            update: { input throws(Stripe.Failure) in
                guard var subscription = subscriptions.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "subscription"), .notFound)
                }
                var items = subscription.items?.data ?? []
                for change in input.update.items {
                    if let id = change.id {
                        guard let index = items.firstIndex(where: { $0.id == id }) else {
                            throw .refused(Stripe.Error.missing(id.description, kind: "subscription item"), .badRequest)
                        }
                        if change.deleted == true {
                            items.remove(at: index)
                            continue
                        }
                        if let quantity = change.quantity { items[index].quantity = quantity }
                        if let price = change.price { items[index].price = priced[price] ?? Stripe.Price(id: price) }
                    } else if let price = change.price {
                        guard let held = priced[price] else {
                            throw .refused(Stripe.Error.missing(price.description, kind: "price"), .badRequest)
                        }
                        items.append(Stripe.Subscription.Item(id: .init("si_test_\(items.count + 1)"), price: held, quantity: change.quantity ?? 1))
                    }
                }
                subscription.items = .init(data: items)
                if let cancel = input.update.cancelAtPeriodEnd { subscription.cancelAtPeriodEnd = cancel }
                if let metadata = input.update.metadata { subscription.metadata = metadata }
                if !input.update.discounts.isEmpty {
                    subscription.discounts = input.update.discounts.compactMap(\.discount).map { .id($0) }
                }
                return subscription
            },
            create: { input throws(Stripe.Failure) in
                let create = input.subscription
                var items: [Stripe.Subscription.Item] = []
                for (index, item) in create.items.enumerated() {
                    guard let price = priced[item.price] else {
                        throw .refused(Stripe.Error.missing(item.price.description, kind: "price"), .badRequest)
                    }
                    items.append(Stripe.Subscription.Item(id: .init("si_test_\(index + 1)"), price: price, quantity: item.quantity ?? 1))
                }
                guard !items.isEmpty else {
                    throw .refused(Stripe.Error(type: "invalid_request_error", message: "items", param: "items"), .badRequest)
                }
                let id = "sub_test_" + (input.key?.description ?? "1")
                let waits = create.paymentBehavior == .wait
                let invoice = Stripe.Invoice(
                    id: .init("in_test_" + (input.key?.description ?? "1")),
                    amountPaid: 0,
                    currency: items[0].price?.currency ?? .init(.eur),
                    status: .open,
                    confirmationSecret: create.expand.contains(.confirmation) ? .init(clientSecret: "pi_test_secret_test", type: "payment_intent") : nil
                )
                return Stripe.Subscription(
                    id: .init(id),
                    metadata: create.metadata,
                    status: waits ? .incomplete : .active,
                    customer: .id(create.customer),
                    items: .init(data: items),
                    cancelAtPeriodEnd: false,
                    discounts: create.discounts.compactMap(\.discount).map { .id($0) },
                    created: 1_765_400_000,
                    latestInvoice: create.expand.isEmpty ? .id(invoice.id) : .object(invoice)
                )
            },
            cancel: { input throws(Stripe.Failure) in
                guard var subscription = subscriptions.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "subscription"), .notFound)
                }
                subscription.status = .canceled
                return subscription
            },
            retrieve: { input throws(Stripe.Failure) in
                guard let subscription = subscriptions.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "subscription"), .notFound)
                }
                return subscription
            }
        )
    }
}
