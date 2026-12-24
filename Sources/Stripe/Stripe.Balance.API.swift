public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe.Balance {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var transactions: Stripe.Balance.Transactions { get }
        }
    }
}

extension Stripe.Balance.API: HTTP.Interface {}
