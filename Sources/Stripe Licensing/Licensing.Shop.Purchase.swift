#if Licensing && Shop
    import Licensing
    import Licensing_Shop
    import Stripe
    import Time

    extension Licensing.Shop.Purchase {
        init(_ session: Stripe.Checkout.Session) {
            let payment: Payment =
                switch (session.status, session.payment) {
                case (.complete, .paid), (.complete, .waived): .paid
                case (.open, _), (.complete, .unpaid): .waiting
                default: .lapsed
                }
            let charge = session.intent?.object?.latestCharge?.object
            self.init(
                id: session.id.description,
                mode: Licensing.Mode(session.livemode),
                created: Time.Instant(secondsSinceUnixEpoch: session.created),
                payment: payment,
                offer: session.link?.id.description,
                email: session.details?.email.map { Licensing.Email($0) },
                refunded: charge.map { $0.refunded || $0.disputed } ?? (session.payment == .waived ? false : nil)
            )
        }
    }
#endif
