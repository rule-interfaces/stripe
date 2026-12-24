extension Stripe.Balance.Transaction {
    @frozen public enum Source: Hashable, Sendable {
        case id(Stripe.Identifier<Source>)
        indirect case charge(Stripe.Charge)
        indirect case refund(Stripe.Refund)
        indirect case dispute(Stripe.Dispute)
        case other(Stripe.Identifier<Source>, object: String)
    }
}

extension Stripe.Balance.Transaction.Source: Identifiable {
    public var id: Stripe.Identifier<Stripe.Balance.Transaction.Source> {
        switch self {
        case .id(let id), .other(let id, _): id
        case .charge(let charge): .init(charge.id)
        case .refund(let refund): .init(refund.id)
        case .dispute(let dispute): .init(dispute.id)
        }
    }
}
