#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Email
    import Stripe
    import Testing

    extension Allocations {
        static let meterPayload: [String: String] = ["value": "1"]
        static let meterEvent = Stripe.Billing.Meter.Event(identifier: "mev_1", name: "calls", payload: meterPayload, timestamp: 1, created: 1, livemode: .test)
        static let subscriptionMetadata: [String: String] = ["sale": "grant"]
        static let contactAddress: Email.Address? = {
            do { return try Email.Address("a@example.com") } catch { return nil }
        }()

        @Test
        func `Stripe.Balance.Transaction.init(id:type:amount:fee:net:currency:created:description:source:exchangeRate:) keeps the transaction`() {
            Self.record("Stripe.Balance.Transaction.init(id:type:amount:fee:net:currency:created:description:source:exchangeRate:)", expected: 0) {
                Benchmark.consume(Stripe.Balance.Transaction(id: "txn_1", type: .charge, amount: 100, fee: 3, net: 97, currency: Self.euro, created: 1))
            }
        }

        @Test
        func `Stripe.Billing.Meter.Event.init(identifier:name:payload:timestamp:created:livemode:) keeps the event`() {
            Self.record("Stripe.Billing.Meter.Event.init(identifier:name:payload:timestamp:created:livemode:)", expected: 0) {
                Benchmark.consume(
                    Stripe.Billing.Meter.Event(identifier: "mev_1", name: "calls", payload: Self.meterPayload, timestamp: 1, created: 1, livemode: .test)
                )
            }
        }

        @Test
        func `Stripe.Billing.Meter.Event.id reads the identifier`() {
            Self.record("Stripe.Billing.Meter.Event.id", expected: 0) { Benchmark.consume(Self.meterEvent.id) }
        }

        @Test
        func `Stripe.Charge.init(id:refunded:disputed:intent:amountRefunded:currency:balanceTransaction:) keeps the charge`() {
            Self.record("Stripe.Charge.init(id:refunded:disputed:intent:amountRefunded:currency:balanceTransaction:)", expected: 0) {
                Benchmark.consume(Stripe.Charge(id: "ch_1", refunded: false, disputed: false))
            }
        }

        @Test
        func `Stripe.Contact.init(_:) keeps the address`() {
            Self.record("Stripe.Contact.init(_:)", expected: 0) {
                if let address = Self.contactAddress { Benchmark.consume(Stripe.Contact(address)) }
            }
        }

        @Test
        func `Stripe.Coupon.init(id:name:duration:months:amount:currency:percent:valid:) keeps the coupon`() {
            Self.record("Stripe.Coupon.init(id:name:duration:months:amount:currency:percent:valid:)", expected: 0) {
                Benchmark.consume(Stripe.Coupon(id: "co_1", duration: .once, valid: true))
            }
        }

        @Test
        func `Stripe.Customer.init(id:email:name:balance:metadata:invoiceSettings:) keeps the customer`() {
            let email: Stripe.Contact = "a@example.com"
            Self.record("Stripe.Customer.init(id:email:name:balance:metadata:invoiceSettings:)", expected: 0) {
                Benchmark.consume(Stripe.Customer(id: "cus_1", email: email, name: "A"))
            }
        }

        @Test
        func `Stripe.Discount.init(id:coupon:start:end:) keeps the discount`() {
            Self.record("Stripe.Discount.init(id:coupon:start:end:)", expected: 0) { Benchmark.consume(Stripe.Discount(id: "di_1")) }
        }

        @Test
        func `Stripe.Dispute.init(id:paymentIntent:charge:) keeps the dispute`() {
            Self.record("Stripe.Dispute.init(id:paymentIntent:charge:)", expected: 0) { Benchmark.consume(Stripe.Dispute(id: "dp_1", paymentIntent: .id("pi_1"))) }
        }

        @Test
        func
            `Stripe.Payment.Intent.init(id:latestCharge:status:clientSecret:amount:currency:customer:description:metadata:method:receiptEmail:statementDescriptorSuffix:created:livemode:) keeps the intent`()
        {
            Self.record(
                "Stripe.Payment.Intent.init(id:latestCharge:status:clientSecret:amount:currency:customer:description:metadata:method:receiptEmail:statementDescriptorSuffix:created:livemode:)",
                expected: 0
            ) {
                Benchmark.consume(Stripe.Payment.Intent(id: "pi_1", latestCharge: .id("ch_1")))
            }
        }

        @Test
        func `Stripe.Price.init(id:active:currency:unitAmount:product:lookupKey:nickname:recurring:) keeps the price`() {
            Self.record("Stripe.Price.init(id:active:currency:unitAmount:product:lookupKey:nickname:recurring:)", expected: 0) {
                Benchmark.consume(Stripe.Price(id: "price_1"))
            }
        }

        @Test
        func `Stripe.Refund.init(id:status:paymentIntent:charge:) keeps the refund`() {
            Self.record("Stripe.Refund.init(id:status:paymentIntent:charge:)", expected: 0) {
                Benchmark.consume(Stripe.Refund(id: "re_1", paymentIntent: .id("pi_1"), charge: .id("ch_1")))
            }
        }

        @Test
        func `Stripe.Subscription.init(id:metadata:status:customer:items:willCancel:discounts:created:latestInvoice:) keeps the subscription`() {
            Self.record("Stripe.Subscription.init(id:metadata:status:customer:items:willCancel:discounts:created:latestInvoice:)", expected: 0) {
                Benchmark.consume(Stripe.Subscription(id: "sub_1", metadata: Self.subscriptionMetadata, customer: .id("cus_1")))
            }
        }
    }
#endif
