#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTML_Site
    import Stripe
    import Stripe_JS
    import Testing

    extension Allocations {
        static let cardForm = Stripe.JS.Card.Form(action: "/card", Stripe.JS.Card(key: "pk_test_invented", field: "payment_method", failure: "card-error", mode: .submit)) {
            HTML.Empty()
        }

        @Test
        func `Stripe.JS.Card.Form.body builds the form`() {
            // CEILING: the body is an HTML view tree whose attributes keep their names and values.
            Self.record("Stripe.JS.Card.Form.body", expected: 8) { Benchmark.consume(Self.cardForm.body) }
        }
    }
#endif
