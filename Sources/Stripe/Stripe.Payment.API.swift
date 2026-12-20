public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe.Payment {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var methods: Stripe.Payment.Methods { get }
            var intents: Stripe.Payment.Intents { get }
        }
    }
}

extension Stripe.Payment.API: HTTP.Interface {}
