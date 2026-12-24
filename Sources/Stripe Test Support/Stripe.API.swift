public import Stripe

extension Stripe.API {
    public static func holding(
        _ sessions: [Stripe.Checkout.Session],
        subscriptions: [Stripe.Subscription] = [],
        refunds: [Stripe.Refund] = [],
        disputes: [Stripe.Dispute] = [],
        accounts: [Stripe.Account] = [],
        customers: [Stripe.Customer] = [],
        coupons: [Stripe.Coupon] = [],
        methods: [Stripe.Payment.Method] = [],
        intents: [Stripe.Payment.Intent] = [],
        prices: [Stripe.Price] = [],
        invoices: [Stripe.Invoice] = [],
        transactions: [Stripe.Balance.Transaction] = []
    ) -> Self {
        Self(
            checkout: Stripe.Checkout.API(sessions: .holding(sessions)),
            customers: .holding(customers),
            coupons: .holding(coupons),
            payment: .holding(methods: methods, intents: intents),
            billing: Stripe.Billing.API(
                portal: Stripe.Billing.Portal.API(sessions: .holding()),
                meter: Stripe.Billing.Meter.API(events: .holding())
            ),
            subscriptions: .holding(subscriptions, prices: prices),
            prices: .holding(prices),
            invoices: .holding(invoices),
            refunds: .holding(refunds),
            disputes: .holding(disputes),
            balance: Stripe.Balance.API(transactions: .holding(transactions)),
            connect: .holding(accounts)
        )
    }

    public static func served(_ api: Stripe.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
