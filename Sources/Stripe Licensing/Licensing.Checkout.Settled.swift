#if Licensing
    import Cardinal
    import Licensing
    import Stripe

    extension Licensing.Checkout.Settled {
        init(_ reference: Reference, asking stripe: Stripe.API) async throws(Licensing.Checkout.Failure) {
            switch reference {
            case .intent(let id):
                self = try await Self(intent: .init(id), asking: stripe)

            case .invoice(let id):
                let invoice: Stripe.Invoice
                do throws(Stripe.Failure) {
                    invoice = try await stripe.invoices.retrieve(id: .init(id), expand: [.payments])
                } catch {
                    throw Licensing.Checkout.Failure(error)
                }
                guard let payments = invoice.payments else { throw .malformed }
                guard let intent = payments.data.first(where: { $0.status == "paid" && $0.payment?.intent != nil })?.payment?.intent else {
                    self.init(intent: nil, fee: .zero)
                    return
                }
                self = try await Self(intent: intent, asking: stripe)
            }
        }

        private init(intent id: Stripe.Identifier<Stripe.Payment.Intent>, asking stripe: Stripe.API) async throws(Licensing.Checkout.Failure) {
            let intent: Stripe.Payment.Intent
            do throws(Stripe.Failure) {
                intent = try await stripe.payment.intents.retrieve(id: id, expand: [.balance])
            } catch {
                throw Licensing.Checkout.Failure(error)
            }
            guard let charge = intent.latestCharge?.object, let transaction = charge.balanceTransaction?.object else {
                throw .unavailable(0)
            }
            var fee = transaction.fee
            if transaction.currency != charge.currency, let rate = transaction.exchangeRate, rate > 0 {
                fee = Int64((Double(fee) / rate).rounded())
            }
            self.init(intent: id.description, fee: Cardinal(UInt(clamping: fee)))
        }
    }
#endif
