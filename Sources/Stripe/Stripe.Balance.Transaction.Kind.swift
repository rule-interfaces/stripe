public import JSON

extension Stripe.Balance.Transaction {
    @frozen public struct Kind: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Stripe.Balance.Transaction.Kind {
    public static var charge: Self { Self(rawValue: "charge") }
    public static var payment: Self { Self(rawValue: "payment") }
    public static var refund: Self { Self(rawValue: "refund") }
    public static var paymentRefund: Self { Self(rawValue: "payment_refund") }
    public static var adjustment: Self { Self(rawValue: "adjustment") }
    public static var payout: Self { Self(rawValue: "payout") }
    public static var transfer: Self { Self(rawValue: "transfer") }
    public static var fee: Self { Self(rawValue: "stripe_fee") }
}

extension Stripe.Balance.Transaction.Kind: JSON.Coded {}
