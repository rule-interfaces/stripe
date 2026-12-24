#if Licensing && Shop
    import Licensing
    import Stripe

    extension Licensing.Email {
        init(_ contact: Stripe.Contact) {
            self.init(contact.rawValue)
        }
    }
#endif
