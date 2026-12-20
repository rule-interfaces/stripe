#if JS
    public import Stripe

    extension Stripe.JS.Card {
        public enum Hook {}
    }

    extension Stripe.JS.Card.Hook {
        public static let key = "data-stripe-card"
        public static let field = "data-stripe-card-field"
        public static let failure = "data-stripe-card-failure"
        public static let mode = "data-stripe-card-mode"
        public static let intent = "data-stripe-card-intent"
        public static let mount = "data-stripe-card-mount"
    }
#endif
