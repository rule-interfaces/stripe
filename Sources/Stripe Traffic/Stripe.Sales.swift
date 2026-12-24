#if Traffic
    public import HTTP
    public import HTTP_Client
    import HTTP_Client_Interface
    import IETF_RFC_9110
    public import Operation_Walk
    public import Stripe
    import Stripe_HTTP_Client
    public import Traffic

    extension Stripe {
        public struct Sales: Sendable {
            let stripe: Stripe.API

            public let product: Traffic.Product

            public let link: Stripe.Identifier<Stripe.Payment.Link>?

            public let tests: Set<Stripe.Checkout.Session.ID>

            public let field: String

            public let limit: Operation.Walk.Limit
        }
    }

    extension Stripe.Sales {
        public init?(
            of product: Traffic.Product,
            link: Stripe.Identifier<Stripe.Payment.Link>?,
            tests: Set<Stripe.Checkout.Session.ID> = [],
            field: String = "app",
            limit: Operation.Walk.Limit,
            key: String,
            over client: HTTP.Client,
            version: Stripe.Version = "2025-03-31.basil"
        ) {
            guard Stripe.Mode(key: key) == .live else { return nil }
            do throws(IETF.RFC.`9110`.Field.Error) {
                self.init(
                    stripe: Stripe.API(over: try Stripe.client(key: key, version: version, over: client)),
                    product: product,
                    link: link,
                    tests: tests,
                    field: field,
                    limit: limit
                )
            } catch {
                return nil
            }
        }
    }

    extension Stripe.Sales {
        func owns(_ session: Stripe.Checkout.Session) -> Bool {
            session.metadata?[field] == product.slug || (link != nil && session.link?.id == link)
        }
    }
#endif
