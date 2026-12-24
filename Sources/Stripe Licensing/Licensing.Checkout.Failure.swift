#if Licensing
    #if Shop
        import Either
        import Operation_Walk
    #endif
    import Licensing
    import Stripe

    extension Licensing.Checkout.Failure {
        init(_ failure: Stripe.Failure) {
            switch failure {
            case .refused(_, let status): self = .unavailable(Swift.Int(status.code))
            case .unreachable: self = .unavailable(0)
            case .unreadable: self = .malformed
            }
        }

        #if Shop
            init(_ failure: Either<Stripe.Failure, Operation.Walk.Error>) {
                switch failure {
                case .left(let failure): self.init(failure)
                case .right: self = .malformed
                }
            }
        #endif
    }
#endif
