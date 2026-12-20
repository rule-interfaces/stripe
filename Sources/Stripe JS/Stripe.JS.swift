#if JS
    public import Stripe

    extension Stripe {
        public enum JS {}
    }

    extension Stripe.JS {
        public static let address = "https://js.stripe.com/v3/"
    }
#endif
