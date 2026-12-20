public import JSON

extension Stripe.Payment.Intent {
    @frozen public enum Status: String, Hashable, Sendable, CaseIterable {
        case needsMethod = "requires_payment_method"
        case needsConfirmation = "requires_confirmation"
        case needsAction = "requires_action"
        case processing
        case needsCapture = "requires_capture"
        case canceled
        case succeeded
    }
}

extension Stripe.Payment.Intent.Status: JSON.Coded {}
