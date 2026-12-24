#if Licensing && Shop
    public import Licensing
    public import Licensing_Shop
    import Stripe

    extension Licensing.Shop.Account {
        public static func stripe(_ mode: Licensing.Mode, purchases: Licensing.Shop.Purchases) -> Self {
            Self(purchases: purchases) { id in
                Stripe.Mode(Stripe.Checkout.Session.ID(id)).map { Licensing.Mode($0) } == mode
            }
        }
    }
#endif
