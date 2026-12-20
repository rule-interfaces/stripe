public import Stripe

extension Stripe.Prices {
    public static func holding(_ prices: [Stripe.Price] = []) -> Self {
        Self(list: { input throws(Stripe.Failure) in
            let page = input.page
            let found = prices.filter { price in
                (page.product == nil || price.product?.id == page.product)
                    && (page.lookupKeys.isEmpty || price.lookupKey.map(page.lookupKeys.contains) == true)
                    && (page.active == nil || price.active == page.active)
            }
            let start = page.startingAfter.flatMap { after in found.firstIndex { $0.id == after }.map { $0 + 1 } } ?? 0
            let rest = found[start...]
            let count = Int(clamping: page.limit ?? 10)
            return Stripe.List(data: Array(rest.prefix(count)), hasMore: rest.count > count)
        })
    }
}
