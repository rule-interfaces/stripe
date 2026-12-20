#if JS
    public import Stripe

    extension Stripe.JS.Card {
        public enum Mode: Sendable, Hashable {
            case submit
            case confirm(field: String)
        }
    }

    extension Stripe.JS.Card.Mode {
        public static let submitted = "submit"
        public static let confirmed = "confirm"

        public var name: String {
            switch self {
            case .submit: Self.submitted
            case .confirm: Self.confirmed
            }
        }

        public var field: String? {
            switch self {
            case .submit: nil
            case .confirm(let field): field
            }
        }
    }
#endif
