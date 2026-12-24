#if Traffic
    import Stripe

    extension Stripe.Balance.Transaction {
        var charge: Stripe.Identifier<Stripe.Charge>? {
            switch source {
            case .charge(let charge): charge.id
            case .refund(let refund): refund.charge?.id
            case .dispute(let dispute): dispute.charge?.id
            case .id, .other, nil: nil
            }
        }

        var isSale: Bool { type == .charge || type == .payment }

        var isRefund: Bool { type == .refund || type == .paymentRefund }

        var isManagedPaymentsFee: Bool {
            charge == nil && type == .fee && description?.hasPrefix("Managed Payments") == true
        }
    }
#endif
