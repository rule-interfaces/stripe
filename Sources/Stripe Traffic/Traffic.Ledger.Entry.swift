#if Traffic
    import Cardinal
    import ISO_4217
    import Stripe
    import Time
    import Traffic

    extension Traffic.Ledger.Entry {
        init(_ booking: Stripe.Balance.Transaction, kind: Traffic.Ledger.Kind, channel: Traffic.Channel, count: Cardinal) {
            self.init(
                at: Time.Instant(secondsSinceUnixEpoch: booking.created),
                kind: kind,
                channel: channel,
                currency: booking.currency.code.value.lowercased(),
                count: count,
                cents: Int(clamping: booking.net)
            )
        }
    }
#endif
