#if Licensing && Shop
    import Either
    public import HTTP
    public import HTTP_Client
    public import Licensing
    public import Licensing_Shop
    import Operation_Walk
    public import Stripe

    private typealias Walk = Operation.Walk

    extension Licensing.Shop.Purchases {
        public static func stripe(_ stripe: Stripe.API, secret: Swift.String, tolerance: Swift.Duration = .seconds(300)) -> Self {
            Self.stripe(asking: stripe, secret: secret, tolerance: tolerance)
        }

        public static func stripe(
            key: Swift.String,
            secret: Swift.String,
            over client: HTTP.Client,
            version: Stripe.Version = "2024-11-20.acacia",
            tolerance: Swift.Duration = .seconds(300)
        ) -> Self {
            Self.stripe(asking: Licensing.Checkout.api(key: key, version: version, over: client), secret: secret, tolerance: tolerance)
        }
    }

    extension Licensing.Shop.Purchases {
        static let mark = "license_sent"

        private static func stripe(asking stripe: Stripe.API?, secret: Swift.String, tolerance: Swift.Duration) -> Self {
            Self(
                read: { input throws(Licensing.Checkout.Failure) in
                    try Licensing.Shop.Event(input.delivery, secret: secret, tolerance: tolerance)
                },
                bought: { input throws(Licensing.Checkout.Failure) in
                    let page = Stripe.Checkout.Session.Page(
                        limit: 100,
                        customerDetails: .init(email: .init(rawValue: input.email.written)),
                        status: .complete,
                        expand: [.init(.charge)]
                    )
                    return try await Self.purchases(Self.api(stripe), from: page, pages: 10)
                },
                find: { input throws(Licensing.Checkout.Failure) in
                    let stripe = try Self.api(stripe)
                    do throws(Stripe.Failure) {
                        return Licensing.Shop.Purchase(try await stripe.checkout.sessions.retrieve(id: .init(input.id), expand: [.charge]))
                    } catch {
                        if case .refused(_, let status) = error, status.code == 404 { return nil }
                        throw Licensing.Checkout.Failure(error)
                    }
                },
                mailed: { input throws(Licensing.Checkout.Failure) in
                    let stripe = try Self.api(stripe)
                    do throws(Stripe.Failure) {
                        return try await stripe.checkout.sessions.retrieve(id: .init(input.id), expand: []).metadata?[Self.mark] != nil
                    } catch {
                        throw Licensing.Checkout.Failure(error)
                    }
                },
                mark: { input throws(Licensing.Checkout.Failure) in
                    let stripe = try Self.api(stripe)
                    do throws(Stripe.Failure) {
                        _ = try await stripe.checkout.sessions.update(id: .init(input.id), .init(metadata: [Self.mark: "true"]))
                    } catch {
                        throw Licensing.Checkout.Failure(error)
                    }
                },
                all: { _ throws(Licensing.Checkout.Failure) in
                    try await Self.purchases(Self.api(stripe), from: .init(limit: 100, status: .complete, expand: [.init(.charge)]), pages: 1_000)
                },
                refunded: { _ throws(Licensing.Checkout.Failure) in
                    try await Self.refunded(Self.api(stripe))
                }
            )
        }

        private static func api(_ stripe: Stripe.API?) throws(Licensing.Checkout.Failure) -> Stripe.API {
            guard let stripe else { throw .unavailable(0) }
            return stripe
        }

        private static func limit(_ pages: Swift.UInt) throws(Licensing.Checkout.Failure) -> Walk.Limit {
            guard let limit = Walk.Limit(pages: pages, items: pages * 100) else { throw .malformed }
            return limit
        }

        private static func purchases(
            _ stripe: Stripe.API,
            from page: Stripe.Checkout.Session.Page,
            pages: Swift.UInt
        ) async throws(Licensing.Checkout.Failure) -> [Licensing.Shop.Purchase] {
            let limit = try Self.limit(pages)
            let sessions: [Stripe.Checkout.Session]
            do throws(Either<Stripe.Failure, Walk.Error>) {
                sessions = try await Stripe.Checkout.Sessions.List.walk(on: stripe.checkout.sessions, from: page, limit: limit)
            } catch {
                throw Licensing.Checkout.Failure(error)
            }
            return sessions.map { Licensing.Shop.Purchase($0) }
        }

        private static func refunded(_ stripe: Stripe.API) async throws(Licensing.Checkout.Failure) -> [Swift.String] {
            let limit = try Self.limit(1_000)
            let refunds: [Stripe.Refund]
            let disputes: [Stripe.Dispute]
            do throws(Either<Stripe.Failure, Walk.Error>) {
                refunds = try await Stripe.Refunds.List.walk(on: stripe.refunds, from: .init(limit: 100, expand: [.init(.charge)]), limit: limit)
                disputes = try await Stripe.Disputes.List.walk(on: stripe.disputes, from: .init(limit: 100), limit: limit)
            } catch {
                throw Licensing.Checkout.Failure(error)
            }
            let whole = refunds.filter { $0.status == .succeeded && $0.charge?.object?.refunded == true }
            let payments = Set(whole.compactMap { $0.paymentIntent?.id } + disputes.compactMap { $0.paymentIntent?.id })
            var ids: [Swift.String] = []
            for payment in payments.sorted(by: { $0.description < $1.description }) {
                do throws(Stripe.Failure) {
                    ids += try await stripe.checkout.sessions.list(.init(limit: 10, paymentIntent: payment)).data.map(\.id.description)
                } catch {
                    throw Licensing.Checkout.Failure(error)
                }
            }
            return ids
        }
    }
#endif
