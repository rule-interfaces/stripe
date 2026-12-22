#if Licensing
    import Cardinal
    import Email
    import IETF_RFC_6531
    public import HTTP
    public import HTTP_Client
    public import Licensing
    public import Stripe
    import Time

    extension Licensing.Payouts {
        public static func stripe(_ stripe: Stripe.API) -> Self {
            Self(
                open: { input throws(Licensing.Payout.Failure) in
                    let email: Email.Address
                    do throws(IETF.RFC.`6531`.Mailbox.Error) {
                        email = try Email.Address(input.email)
                    } catch {
                        throw .malformed
                    }
                    let create = Stripe.Account.Create(email: email, metadata: [Self.payee: input.payee.description])
                    do throws(Stripe.Failure) {
                        return try await stripe.connect.accounts.create(create, key: .init("payee-" + input.payee.description)).id.description
                    } catch {
                        throw Licensing.Payout.Failure(error)
                    }
                },
                onboard: { input throws(Licensing.Payout.Failure) in
                    guard let back = Licensing.Checkout.address(input.back), let again = Licensing.Checkout.address(input.again) else {
                        throw .malformed
                    }
                    let link: Stripe.Account.Link
                    do throws(Stripe.Failure) {
                        link = try await stripe.connect.links.create(.init(account: .init(input.account), refresh: again, back: back))
                    } catch {
                        throw Licensing.Payout.Failure(error)
                    }
                    guard link.url.scheme?.value == "https" else { throw .malformed }
                    return link.url.description
                },
                ready: { input throws(Licensing.Payout.Failure) in
                    do throws(Stripe.Failure) {
                        return try await stripe.connect.accounts.retrieve(id: .init(input.account)).payable == true
                    } catch {
                        throw Licensing.Payout.Failure(error)
                    }
                },
                pay: { input throws(Licensing.Payout.Failure) in
                    try await Self.pay(input.payout, to: input.account, over: stripe)
                }
            )
        }

        public static func stripe(key: Swift.String, over client: HTTP.Client, version: Stripe.Version = "2025-03-31.basil") -> Self {
            guard let stripe = Licensing.Checkout.api(key: key, version: version, over: client) else {
                return Self(
                    open: { _ throws(Licensing.Payout.Failure) in throw .unavailable(0) },
                    onboard: { _ throws(Licensing.Payout.Failure) in throw .unavailable(0) },
                    ready: { _ throws(Licensing.Payout.Failure) in throw .unavailable(0) },
                    pay: { _ throws(Licensing.Payout.Failure) in throw .unavailable(0) }
                )
            }
            return Self.stripe(stripe)
        }

        static func pay(_ payout: Licensing.Payout, to account: Swift.String, over stripe: Stripe.API) async throws(Licensing.Payout.Failure) -> Swift.String {
            guard payout.amount > 0, let currency = Stripe.Currency(rawValue: payout.currency.uppercased()) else { throw .malformed }
            let transfer = Stripe.Transfer.Create(
                amount: Swift.Int64(clamping: UInt(payout.amount)),
                currency: currency,
                destination: .init(account),
                group: "payout-\(payout.period.from.seconds)-\(payout.period.until.seconds)",
                metadata: [
                    Self.creator: payout.creator.description,
                    "from": "\(payout.period.from.seconds)",
                    "until": "\(payout.period.until.seconds)",
                    "receipts": "\(Swift.Set(payout.shares.map(\.receipt)).count)",
                ]
            )
            do throws(Stripe.Failure) {
                return try await stripe.connect.transfers.create(transfer, key: .init(payout.key)).id.description
            } catch {
                throw Licensing.Payout.Failure(error)
            }
        }

        static let creator = "creator"
        static let payee = "payee"
    }
#endif
