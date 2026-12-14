public import Stripe

extension Stripe.Transfers {
    public static func holding(_ accounts: [Stripe.Account]) -> Self {
        Self(create: { input throws(Stripe.Failure) in
            let transfer = input.transfer
            guard accounts.contains(where: { $0.id == transfer.destination && $0.payable == true }) else {
                throw .refused(
                    Stripe.Error(type: "invalid_request_error", message: "No such destination: '\(transfer.destination)'", param: "destination"),
                    .badRequest
                )
            }
            guard transfer.amount > 0 else {
                throw .refused(Stripe.Error(type: "invalid_request_error", message: "amount", param: "amount"), .badRequest)
            }
            return Stripe.Transfer(
                id: Stripe.Identifier("tr_test_" + (input.key?.description ?? "1")),
                amount: transfer.amount,
                currency: transfer.currency,
                destination: transfer.destination,
                group: transfer.group,
                created: 1_765_400_000,
                livemode: false,
                reversed: false,
                metadata: transfer.metadata
            )
        })
    }
}
