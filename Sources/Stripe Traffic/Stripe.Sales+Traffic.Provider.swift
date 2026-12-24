#if Traffic
    public import Either
    public import Operation_Walk
    public import Stripe
    public import Traffic

    extension Stripe.Sales: Traffic.Provider {
        public func ledger() async throws(Either<Stripe.Failure, Operation.Walk.Error>) -> Traffic.Ledger {
            let sessions = try await Stripe.Checkout.Sessions.List.walk(
                on: stripe.checkout.sessions,
                from: Stripe.Checkout.Session.Page(limit: 100, expand: [.init(.charge)]),
                limit: limit
            )
            let transactions = try await Stripe.Balance.Transactions.List.walk(
                on: stripe.balance.transactions,
                from: Stripe.Balance.Transaction.Page(limit: 100, expand: [.init(.source)]),
                limit: limit
            )
            return Traffic.Ledger(of: self, sessions: sessions, transactions: transactions)
        }
    }
#endif
