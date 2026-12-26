#if Licensing
    import JSON
    import Licensing
    import Stripe
    import Time

    extension Licensing.Meter.Event {
        init(_ delivery: Licensing.Checkout.Delivery, secret: Swift.String, tolerance: Swift.Duration) throws(Licensing.Checkout.Failure) {
            let event = try Licensing.Checkout.event(delivery, secret: secret, tolerance: tolerance)
            let moment = delivery.moment
            guard Swift.String(event.data.object.json["metadata"]["sale"] as JSON?) == Licensing.Meter.sale else {
                self = .other
                return
            }
            switch event.kind {
            case .completed, .succeeded:
                let session: Stripe.Checkout.Session
                do throws(JSON.Error) {
                    session = try event.object()
                } catch {
                    throw .malformed
                }
                guard session.mode == .subscription, session.payment == .paid || session.payment == .waived else {
                    self = .other
                    return
                }
                guard let id = session.subscription?.id,
                    let customer = session.customer?.id,
                    let holder = session.metadata?["holder"],
                    let price = session.metadata?["price"]
                else { throw .malformed }
                self = .started(
                    .init(id: id.description, holder: holder, customer: customer.description, price: price, since: moment, test: event.livemode == .test)
                )

            case .deleted:
                let subscription: Stripe.Subscription
                do throws(JSON.Error) {
                    subscription = try event.object()
                } catch {
                    throw .malformed
                }
                guard let customer = subscription.customer?.id,
                    let holder = subscription.metadata?["holder"],
                    let price = subscription.metadata?["price"]
                else { throw .malformed }
                self = .ended(
                    .init(
                        id: subscription.id.description,
                        holder: holder,
                        customer: customer.description,
                        price: price,
                        since: moment,
                        test: event.livemode == .test,
                        until: moment
                    )
                )

            case .paid, .refunded, .disputed, .declined, .settled, .charged, .refused, .added, .altered, .removed, nil:
                self = .other
            }
        }
    }
#endif
