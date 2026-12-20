public import JSON

extension Stripe.Payment.Method.Card {
    @frozen public enum Brand: String, Hashable, Sendable, CaseIterable {
        case amex
        case cartesBancaires = "cartes_bancaires"
        case diners
        case discover
        case eftposAustralia = "eftpos_au"
        case jcb
        case link
        case mastercard
        case unionpay
        case visa
        case unknown
    }
}

extension Stripe.Payment.Method.Card.Brand: JSON.Coded {}
