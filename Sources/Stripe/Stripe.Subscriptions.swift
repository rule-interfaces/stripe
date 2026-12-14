public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func retrieve(id: Stripe.Identifier<Stripe.Subscription>) async throws(Stripe.Failure) -> Stripe.Subscription
        }
    }
}

extension Stripe.Subscriptions: HTTP.Interface {}

extension Stripe.Subscriptions.Retrieve.Input: JSON.Coded {}
