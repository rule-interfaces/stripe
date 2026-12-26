#if Licensing
    import Cardinal
    import Email
    import JSON
    import Licensing
    import Stripe

    extension Licensing.Checkout.Event {
        init(_ delivery: Licensing.Checkout.Delivery, secret: Swift.String, tolerance: Swift.Duration, company: Swift.String) throws(Licensing.Checkout.Failure) {
            let event = try Licensing.Checkout.event(delivery, secret: secret, tolerance: tolerance)
            let object = event.data.object.json
            switch event.kind {
            case .completed, .succeeded:
                guard Swift.String(object["metadata"]["sale"] as JSON?) == Licensing.Checkout.sale else {
                    self = .other
                    return
                }
                self = try Self(paid: event, company: company)

            case .paid:
                let details = object["parent"]["subscription_details"]
                guard (Swift.String(details["subscription"] as JSON?) ?? Swift.String(object["subscription"] as JSON?)) != nil else {
                    self = .other
                    return
                }
                let marks = [details["metadata"]["sale"], object["subscription_details"]["metadata"]["sale"]].compactMap { Swift.String($0 as JSON?) }
                guard marks.contains(Licensing.Checkout.sale) else {
                    self = .other
                    return
                }
                self = try Self(received: event)

            case .deleted:
                guard Swift.String(object["metadata"]["sale"] as JSON?) == Licensing.Checkout.sale else {
                    self = .other
                    return
                }
                let subscription: Stripe.Subscription
                do throws(JSON.Error) {
                    subscription = try event.object()
                } catch {
                    throw .malformed
                }
                self = .ended(subscription: subscription.id.description)

            case .refunded:
                let charge: Stripe.Charge
                do throws(JSON.Error) {
                    charge = try event.object()
                } catch {
                    throw .malformed
                }
                guard let intent = charge.intent, let returned = charge.amountRefunded, returned > 0 else {
                    self = .other
                    return
                }
                self = .refunded(intent: intent.description, total: Cardinal(UInt(clamping: returned)), test: event.livemode == .test)

            case .disputed, .declined, .settled, .charged, .refused, .added, .altered, .removed, nil:
                self = .other
            }
        }

        init(paid event: Stripe.Event, company key: Swift.String) throws(Licensing.Checkout.Failure) {
            let session: Stripe.Checkout.Session
            do throws(JSON.Error) {
                session = try event.object()
            } catch {
                throw .malformed
            }
            guard session.payment == .paid || session.payment == .waived else {
                self = .other
                return
            }
            guard let email = session.details?.email?.rawValue,
                let plan = session.metadata?["plan"],
                let term = session.metadata?["term"].flatMap(Licensing.Grant.Term.init(rawValue:)),
                let amount = session.amountTotal,
                let currency = session.currency
            else { throw .malformed }
            let company = session.customFields.first { $0.key == key }?.text?.value
            self = .paid(
                .init(
                    payment: session.id.description,
                    licensee: [company, session.details?.name].compactMap { $0 }.first { !$0.isEmpty } ?? email,
                    email: Licensing.Email(email),
                    plan: plan,
                    term: term,
                    amount: Cardinal(UInt(clamping: amount)),
                    tax: Cardinal(UInt(clamping: session.totals?.amountTax ?? 0)),
                    currency: currency.code,
                    subscription: session.subscription?.id.description,
                    test: event.livemode == .test,
                    holder: session.metadata?["holder"],
                    customer: session.customer?.id.description,
                    intent: session.intent?.id.description
                )
            )
        }

        init(received event: Stripe.Event) throws(Licensing.Checkout.Failure) {
            let invoice: Stripe.Invoice
            do throws(JSON.Error) {
                invoice = try event.object()
            } catch {
                throw .malformed
            }
            guard let subscription = invoice.parent?.subscriptionDetails?.subscription ?? invoice.subscription else { throw .malformed }
            self = .received(
                id: invoice.id.description,
                subscription: subscription.id.description,
                amount: Cardinal(UInt(clamping: invoice.paid)),
                tax: Cardinal(UInt(clamping: invoice.paid - (invoice.net ?? invoice.paid))),
                currency: invoice.currency.code,
                test: event.livemode == .test
            )
        }
    }
#endif
