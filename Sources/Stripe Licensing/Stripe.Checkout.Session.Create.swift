#if Licensing
    import Cardinal
    import Email
    import IETF_RFC_6531
    import Licensing
    import Stripe

    extension Stripe.Checkout.Session.Create {
        init?(
            _ purchase: Licensing.Purchase,
            taxCode: Stripe.Tax.Code,
            company: Stripe.Checkout.Session.Create.Field,
            billingAddress: Stripe.Checkout.Session.Create.Collection,
            managedPayments: Stripe.Checkout.Session.Create.Toggle
        ) {
            guard let currency = Stripe.Currency(rawValue: purchase.currency),
                let paid = Licensing.Checkout.address(purchase.paid),
                let left = Licensing.Checkout.address(purchase.left)
            else { return nil }
            let email: Email.Address?
            if let written = purchase.email {
                do throws(IETF.RFC.`6531`.Mailbox.Error) {
                    email = try Email.Address(written)
                } catch {
                    return nil
                }
            } else {
                email = nil
            }
            var company = company
            if let name = purchase.company, company.type == .text {
                company.text = .init(defaultValue: name)
            }
            var metadata = ["sale": Licensing.Checkout.sale, "plan": purchase.plan, "term": purchase.term.rawValue]
            metadata["holder"] = purchase.holder
            let yearly = purchase.term == .yearly
            self.init(
                mode: yearly ? .subscription : .payment,
                successURL: .init(sessionAfter: paid),
                cancelURL: left,
                lineItems: [
                    .init(
                        priceData: .init(
                            currency: currency,
                            unitAmount: Swift.Int64(clamping: UInt(purchase.amount)),
                            productData: .init(name: purchase.label, taxCode: taxCode),
                            recurring: yearly ? .init(interval: .year) : nil
                        ),
                        quantity: 1
                    )
                ],
                metadata: metadata,
                billingAddressCollection: billingAddress,
                customFields: [company],
                subscriptionData: yearly ? .init(metadata: ["sale": Licensing.Checkout.sale]) : nil,
                customerCreation: yearly ? nil : .always,
                managedPayments: managedPayments,
                customerEmail: email
            )
        }
    }

    extension Stripe.Checkout.Session.Create {
        init?(
            _ offer: Licensing.Subscription.Offer,
            billingAddress: Stripe.Checkout.Session.Create.Collection,
            managedPayments: Stripe.Checkout.Session.Create.Toggle
        ) {
            guard let paid = Licensing.Checkout.address(offer.paid), let left = Licensing.Checkout.address(offer.left) else { return nil }
            let metadata = ["sale": Licensing.Meter.sale, "holder": offer.holder, "price": offer.price]
            self.init(
                mode: .subscription,
                successURL: .init(paid),
                cancelURL: left,
                lineItems: [.init(price: .init(offer.price))],
                metadata: metadata,
                billingAddressCollection: billingAddress,
                subscriptionData: .init(metadata: metadata),
                managedPayments: managedPayments
            )
        }
    }
#endif
