import Stripe
import Testing

@Suite
struct `Stripe.Paging Tests` {
    @Test
    func `the next page of a list keeps the list's filters and starts after the last object`() {
        #expect(
            Stripe.Invoice.Page(customer: "cus_1", subscription: "sub_1", status: .paid, limit: 10).after("in_1")
                == Stripe.Invoice.Page(customer: "cus_1", subscription: "sub_1", status: .paid, limit: 10, startingAfter: "in_1")
        )
        #expect(
            Stripe.Price.Page(product: "prod_1", lookupKeys: ["year"], active: true, limit: 10).after("price_1")
                == Stripe.Price.Page(product: "prod_1", lookupKeys: ["year"], active: true, limit: 10, startingAfter: "price_1")
        )
        #expect(
            Stripe.Page<Stripe.Identifier<Stripe.Coupon>>(limit: 10).after("co_1")
                == Stripe.Page(limit: 10, startingAfter: "co_1")
        )
    }
}
