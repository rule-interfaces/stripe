public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe.Connect {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accounts: Stripe.Accounts { get }
            var links: Stripe.Account.Links { get }
            var transfers: Stripe.Transfers { get }
        }
    }
}

extension Stripe.Connect.API: HTTP.Interface {}
