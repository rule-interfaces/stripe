public import JSON

extension Stripe.Price.Recurring {
    @frozen public enum Interval: String, Hashable, Sendable, CaseIterable {
        case day
        case week
        case month
        case year
    }
}

extension Stripe.Price.Recurring.Interval: JSON.Coded {}
