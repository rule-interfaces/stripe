#if Licensing && Shop
    import Licensing
    import Stripe

    extension Licensing.Mode {
        init(_ mode: Stripe.Mode) {
            switch mode {
            case .live: self = .live
            case .test: self = .test
            }
        }
    }
#endif
