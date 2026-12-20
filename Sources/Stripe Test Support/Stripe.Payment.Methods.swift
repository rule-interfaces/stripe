public import Stripe

extension Stripe.Payment.Methods {
    public static func holding(_ methods: [Stripe.Payment.Method] = []) -> Self {
        Self(
            attach: { input throws(Stripe.Failure) in
                guard var method = methods.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "payment method"), .notFound)
                }
                method.customer = input.attach.customer
                return method
            },
            retrieve: { input throws(Stripe.Failure) in
                guard let method = methods.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "payment method"), .notFound)
                }
                return method
            },
            list: { input throws(Stripe.Failure) in
                let own = methods.filter { $0.customer == input.customer && $0.card != nil }
                let start = input.page.startingAfter.flatMap { after in own.firstIndex { $0.id == after }.map { $0 + 1 } } ?? 0
                let rest = own[start...]
                let count = Int(clamping: input.page.limit ?? 10)
                return Stripe.List(data: Array(rest.prefix(count)), hasMore: rest.count > count)
            }
        )
    }
}
