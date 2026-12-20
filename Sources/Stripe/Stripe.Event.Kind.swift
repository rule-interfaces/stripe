extension Stripe.Event {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case completed = "checkout.session.completed"
        case succeeded = "checkout.session.async_payment_succeeded"
        case paid = "invoice.paid"
        case deleted = "customer.subscription.deleted"
        case refunded = "charge.refunded"
        case disputed = "charge.dispute.created"
        case declined = "invoice.payment_failed"
        case settled = "invoice.payment_succeeded"
        case charged = "payment_intent.succeeded"
        case refused = "payment_intent.payment_failed"
    }
}
