extension Stripe.Identifier where Object == Stripe.Balance.Transaction.Source {
    public init<Sourced>(_ id: Stripe.Identifier<Sourced>) {
        self.init(rawValue: id.rawValue)
    }
}
