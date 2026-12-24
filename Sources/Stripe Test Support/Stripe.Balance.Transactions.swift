public import Stripe

extension Stripe.Balance.Transactions {
    public static func holding(_ transactions: [Stripe.Balance.Transaction]) -> Self {
        Self(list: { input throws(Stripe.Failure) in
            let start = input.page.startingAfter.flatMap { after in transactions.firstIndex { $0.id == after }.map { $0 + 1 } } ?? 0
            let rest = transactions[start...]
            let count = Int(clamping: input.page.limit ?? 10)
            return Stripe.List(data: Array(rest.prefix(count)), hasMore: rest.count > count)
        })
    }
}
