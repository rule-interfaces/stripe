public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var checkout: Stripe.Checkout.API { get }
            var customers: Stripe.Customers { get }
            var coupons: Stripe.Coupons { get }
            var payment: Stripe.Payment.API { get }
            var billing: Stripe.Billing.API { get }
            var subscriptions: Stripe.Subscriptions { get }
            var prices: Stripe.Prices { get }
            var invoices: Stripe.Invoices { get }
            var refunds: Stripe.Refunds { get }
            var disputes: Stripe.Disputes { get }
            var balance: Stripe.Balance.API { get }
            var connect: Stripe.Connect.API { get }
        }
    }
}

extension Stripe.API: HTTP.Interface {}
