public import Stripe

extension Stripe.Accounts {
    public static func holding(_ accounts: [Stripe.Account]) -> Self {
        Self(
            create: { input throws(Stripe.Failure) in
                let number = input.key?.description ?? "\(accounts.count + 1)"
                return Stripe.Account(
                    id: Stripe.Identifier("acct_test_" + number),
                    email: input.account.email.map(Stripe.Contact.init),
                    country: input.account.country,
                    payable: false,
                    submitted: false,
                    metadata: input.account.metadata
                )
            },
            retrieve: { input throws(Stripe.Failure) in
                guard let account = accounts.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description, kind: "account"), .notFound)
                }
                return account
            }
        )
    }
}
