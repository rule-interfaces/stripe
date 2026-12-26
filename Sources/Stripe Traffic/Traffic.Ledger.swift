#if Traffic
    import Cardinal
    import ISO_4217
    import Stripe
    import Time
    import Traffic

    extension Traffic.Ledger {
        init(of sales: Stripe.Sales, sessions: [Stripe.Checkout.Session], transactions: [Stripe.Balance.Transaction]) {
            let booked = Dictionary(grouping: transactions.filter { $0.charge != nil }, by: \.charge)
            var entries: [Traffic.Ledger.Entry] = []
            var notes: [String] = []
            var own: Set<Stripe.Identifier<Stripe.Charge>?> = []
            for session in sessions where session.livemode == .live && sales.owns(session) {
                let charge = session.intent?.object?.latestCharge?.object
                let isPaid = session.status == .complete && session.payment == .paid
                let isRefunded = charge?.refunded == true
                let isKept = isPaid && !isRefunded
                let channel =
                    sales.tests.contains(session.id) && !isKept
                    ? .test : Traffic.Channel(reference: session.reference ?? "") ?? .unknown
                let at = Time.Instant(secondsSinceUnixEpoch: session.created)
                entries.append(.init(at: at, kind: .checkout, channel: channel, count: 1))
                if session.status == .expired && !isPaid {
                    entries.append(.init(at: at, kind: .abandoned, channel: channel, count: 1))
                }
                guard isPaid else { continue }
                let bookings = (charge.flatMap { booked[$0.id] } ?? []).sorted { $0.created < $1.created }
                guard bookings.contains(where: \.isSale) else {
                    notes.append("no ledger entry for \(session.id)")
                    entries.append(.init(at: at, kind: .sale, channel: channel, count: 1, money: session.currency?.money(0)))
                    continue
                }
                own.insert(charge?.id)
                let full = isRefunded ? bookings.last(where: \.isRefund)?.id : nil
                for booking in bookings {
                    entries.append(.init(booking, kind: booking.isSale ? .sale : .refund, channel: channel, count: booking.isSale || booking.id == full ? 1 : 0))
                }
            }
            let fees = transactions.filter(\.isManagedPaymentsFee)
            entries += fees.map { .init($0, kind: .fee, channel: .stripe, count: 0) }
            let others = booked.count { charge, bookings in !own.contains(charge) && bookings.contains(where: \.isSale) }
            if others > 0 && !fees.isEmpty {
                notes.append("\(others) other charges share the Managed Payments fees")
            }
            notes += (fees + booked.values.joined()).filter { $0.currency.money($0.net) == nil }.map { "no amount for \($0.id)" }
            self.init(entries: entries, note: notes.joined(separator: "; "))
        }
    }
#endif
