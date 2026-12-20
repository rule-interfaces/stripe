#if JS
    public import Stripe

    extension Stripe.JS.Card {
        public enum Answer {}
    }

    extension Stripe.JS.Card.Answer {
        public static let error = "error"
        public static let action = "action"
        public static let secret = "client_secret"
        public static let id = "id"
        public static let address = "address"
    }
#endif
