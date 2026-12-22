public import Stripe

extension Stripe.Payment.Intents {
    public static func holding(_ intents: [Stripe.Payment.Intent] = []) -> Self {
        Self(
            confirm: { input throws(Stripe.Failure) in
                guard var intent = intents.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "payment intent"), .notFound)
                }
                if let method = input.confirm.method { intent.method = .id(method) }
                guard intent.method != nil else {
                    throw .refused(
                        Stripe.Error(type: "invalid_request_error", message: "payment_method", param: "payment_method"),
                        .badRequest
                    )
                }
                intent.status = .succeeded
                return intent
            },
            create: { input throws(Stripe.Failure) in
                let intent = input.intent
                guard intent.amount > 0 else {
                    throw .refused(Stripe.Error(type: "invalid_request_error", message: "amount", param: "amount"), .badRequest)
                }
                let id = "pi_test_" + (input.key?.description ?? "1")
                return Stripe.Payment.Intent(
                    id: Stripe.Identifier(id),
                    status: intent.confirm == true && intent.method != nil ? .succeeded : .needsMethod,
                    clientSecret: id + "_secret_test",
                    amount: intent.amount,
                    currency: intent.currency,
                    customer: intent.customer.map { .id($0) },
                    description: intent.description,
                    metadata: intent.metadata,
                    method: intent.method.map { .id($0) },
                    receiptEmail: intent.receiptEmail.map(Stripe.Contact.init),
                    statementDescriptorSuffix: intent.statementDescriptorSuffix,
                    created: 1_765_400_000,
                    livemode: .test
                )
            },
            retrieve: { input throws(Stripe.Failure) in
                guard let intent = intents.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "payment intent"), .notFound)
                }
                return intent
            }
        )
    }
}
