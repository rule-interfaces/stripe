#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP_Router
    import Stripe
    import Testing

    extension Allocations {
        @Test
        func `Stripe.Account.Links.Create.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Account.Links.Create.route", expected: 2) { Benchmark.consume(Stripe.Account.Links.Create.route) }
        }

        @Test
        func `Stripe.Accounts.Create.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Accounts.Create.route", expected: 2) { Benchmark.consume(Stripe.Accounts.Create.route) }
        }

        @Test
        func `Stripe.Accounts.Retrieve.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Accounts.Retrieve.route", expected: 2) { Benchmark.consume(Stripe.Accounts.Retrieve.route) }
        }

        @Test
        func `Stripe.Balance.Transactions.List.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Balance.Transactions.List.route", expected: 3) { Benchmark.consume(Stripe.Balance.Transactions.List.route) }
        }

        @Test
        func `Stripe.Billing.Meter.Events.Create.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Billing.Meter.Events.Create.route", expected: 2) { Benchmark.consume(Stripe.Billing.Meter.Events.Create.route) }
        }

        @Test
        func `Stripe.Billing.Portal.Sessions.Create.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Billing.Portal.Sessions.Create.route", expected: 2) { Benchmark.consume(Stripe.Billing.Portal.Sessions.Create.route) }
        }

        @Test
        func `Stripe.Checkout.Sessions.Create.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Checkout.Sessions.Create.route", expected: 2) { Benchmark.consume(Stripe.Checkout.Sessions.Create.route) }
        }

        @Test
        func `Stripe.Checkout.Sessions.List.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Checkout.Sessions.List.route", expected: 2) { Benchmark.consume(Stripe.Checkout.Sessions.List.route) }
        }

        @Test
        func `Stripe.Checkout.Sessions.Retrieve.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Checkout.Sessions.Retrieve.route", expected: 2) { Benchmark.consume(Stripe.Checkout.Sessions.Retrieve.route) }
        }

        @Test
        func `Stripe.Checkout.Sessions.Update.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Checkout.Sessions.Update.route", expected: 2) { Benchmark.consume(Stripe.Checkout.Sessions.Update.route) }
        }

        @Test
        func `Stripe.Coupons.Retrieve.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Coupons.Retrieve.route", expected: 2) { Benchmark.consume(Stripe.Coupons.Retrieve.route) }
        }

        @Test
        func `Stripe.Customers.Create.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Customers.Create.route", expected: 2) { Benchmark.consume(Stripe.Customers.Create.route) }
        }

        @Test
        func `Stripe.Customers.Retrieve.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Customers.Retrieve.route", expected: 2) { Benchmark.consume(Stripe.Customers.Retrieve.route) }
        }

        @Test
        func `Stripe.Customers.Update.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Customers.Update.route", expected: 2) { Benchmark.consume(Stripe.Customers.Update.route) }
        }

        @Test
        func `Stripe.Disputes.List.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Disputes.List.route", expected: 2) { Benchmark.consume(Stripe.Disputes.List.route) }
        }

        @Test
        func `Stripe.Invoices.List.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Invoices.List.route", expected: 2) { Benchmark.consume(Stripe.Invoices.List.route) }
        }

        @Test
        func `Stripe.Invoices.Pay.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Invoices.Pay.route", expected: 3) { Benchmark.consume(Stripe.Invoices.Pay.route) }
        }

        @Test
        func `Stripe.Invoices.Preview.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Invoices.Preview.route", expected: 2) { Benchmark.consume(Stripe.Invoices.Preview.route) }
        }

        @Test
        func `Stripe.Invoices.Retrieve.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Invoices.Retrieve.route", expected: 2) { Benchmark.consume(Stripe.Invoices.Retrieve.route) }
        }

        @Test
        func `Stripe.Payment.Intents.Confirm.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Payment.Intents.Confirm.route", expected: 3) { Benchmark.consume(Stripe.Payment.Intents.Confirm.route) }
        }

        @Test
        func `Stripe.Payment.Intents.Create.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Payment.Intents.Create.route", expected: 2) { Benchmark.consume(Stripe.Payment.Intents.Create.route) }
        }

        @Test
        func `Stripe.Payment.Intents.Retrieve.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Payment.Intents.Retrieve.route", expected: 2) { Benchmark.consume(Stripe.Payment.Intents.Retrieve.route) }
        }

        @Test
        func `Stripe.Payment.Methods.Attach.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Payment.Methods.Attach.route", expected: 3) { Benchmark.consume(Stripe.Payment.Methods.Attach.route) }
        }

        @Test
        func `Stripe.Payment.Methods.List.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Payment.Methods.List.route", expected: 3) { Benchmark.consume(Stripe.Payment.Methods.List.route) }
        }

        @Test
        func `Stripe.Payment.Methods.Retrieve.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Payment.Methods.Retrieve.route", expected: 2) { Benchmark.consume(Stripe.Payment.Methods.Retrieve.route) }
        }

        @Test
        func `Stripe.Prices.List.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Prices.List.route", expected: 2) { Benchmark.consume(Stripe.Prices.List.route) }
        }

        @Test
        func `Stripe.Refunds.List.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Refunds.List.route", expected: 2) { Benchmark.consume(Stripe.Refunds.List.route) }
        }

        @Test
        func `Stripe.Subscriptions.Cancel.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Subscriptions.Cancel.route", expected: 2) { Benchmark.consume(Stripe.Subscriptions.Cancel.route) }
        }

        @Test
        func `Stripe.Subscriptions.Create.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Subscriptions.Create.route", expected: 2) { Benchmark.consume(Stripe.Subscriptions.Create.route) }
        }

        @Test
        func `Stripe.Subscriptions.Retrieve.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Subscriptions.Retrieve.route", expected: 2) { Benchmark.consume(Stripe.Subscriptions.Retrieve.route) }
        }

        @Test
        func `Stripe.Subscriptions.Update.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Subscriptions.Update.route", expected: 2) { Benchmark.consume(Stripe.Subscriptions.Update.route) }
        }

        @Test
        func `Stripe.Transfers.Create.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Transfers.Create.route", expected: 2) { Benchmark.consume(Stripe.Transfers.Create.route) }
        }

        @Test
        func `Stripe.Webhook.Deliver.route builds its route`() {
            // CEILING: HTTP.Route keeps the route in one closure context, and each literal path part keeps its bytes.
            Self.record("Stripe.Webhook.Deliver.route", expected: 1) { Benchmark.consume(Stripe.Webhook.Deliver.route) }
        }
    }
#endif
