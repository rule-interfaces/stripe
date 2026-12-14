public import Stripe

extension Stripe.API {
    public static func holding(
        _ sessions: [Stripe.Checkout.Session],
        subscriptions: [Stripe.Subscription] = [],
        refunds: [Stripe.Refund] = [],
        disputes: [Stripe.Dispute] = [],
        accounts: [Stripe.Account] = []
    ) -> Self {
        Self(
            checkout: Stripe.Checkout.API(sessions: .holding(sessions)),
            billing: Stripe.Billing.API(
                portal: Stripe.Billing.Portal.API(sessions: .holding()),
                meter: Stripe.Billing.Meter.API(events: .holding())
            ),
            subscriptions: .holding(subscriptions),
            refunds: .holding(refunds),
            disputes: .holding(disputes),
            connect: .holding(accounts)
        )
    }

    public static func served(_ api: Stripe.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
