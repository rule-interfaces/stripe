#if Traffic
    import ISO_4217
    import Money
    import Stripe

    extension Stripe.Currency {
        func money(_ amount: Int64) -> Money? {
            let units: Int64 =
                switch code {
                case .isk, .ugx: amount / 100
                case .mga: amount * 100
                default: amount
                }
            return Money(minorUnits: units, currency: code)
        }
    }
#endif
