#if Licensing
    public import Licensing
    import Stripe
    import Time

    extension Licensing.Payout.Redirection {
        public init?(
            _ delivery: Licensing.Checkout.Delivery,
            secret: Swift.String,
            tolerance: Swift.Duration = .seconds(300)
        ) throws(Licensing.Checkout.Failure) {
            let event = try Licensing.Checkout.event(delivery, secret: secret, tolerance: tolerance)
            switch event.kind {
            case .added, .altered, .removed: break
            case .completed, .succeeded, .paid, .deleted, .refunded, .disputed, .declined, .settled, .charged, .refused, nil: return nil
            }
            guard let account = event.account else { throw .malformed }
            self.init(account: account.description, moment: Time.Instant(secondsSinceUnixEpoch: event.created), mode: event.livemode == .test ? .test : .live)
        }
    }
#endif
