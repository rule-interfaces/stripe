public import Stripe

extension Stripe.Account.Links {
    public static func holding() -> Self {
        Self(create: { input throws(Stripe.Failure) in
            Stripe.Account.Link(
                url: IETF.RFC.`3986`.URI(unchecked: "https://connect.stripe.com/setup/e/" + input.link.account.description),
                created: 1_765_400_000,
                expires: 1_765_400_300
            )
        })
    }
}
