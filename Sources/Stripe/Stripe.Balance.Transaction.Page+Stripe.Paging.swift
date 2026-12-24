extension Stripe.Balance.Transaction.Page: Stripe.Paging {
    public func after(_ id: Stripe.Identifier<Stripe.Balance.Transaction>) -> Self {
        Self(limit: limit, startingAfter: id, expand: expand)
    }
}
