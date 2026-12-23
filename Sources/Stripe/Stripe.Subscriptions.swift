public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func update(
                id: Stripe.Identifier<Stripe.Subscription>,
                _ update: Stripe.Subscription.Update
            ) async throws(Stripe.Failure) -> Stripe.Subscription

            func create(
                _ subscription: Stripe.Subscription.Create,
                key: Stripe.Idempotency.Key?
            ) async throws(Stripe.Failure) -> Stripe.Subscription

            func cancel(id: Stripe.Identifier<Stripe.Subscription>) async throws(Stripe.Failure) -> Stripe.Subscription

            func retrieve(
                id: Stripe.Identifier<Stripe.Subscription>,
                expand: [Stripe.Subscription.Expansion]
            ) async throws(Stripe.Failure) -> Stripe.Subscription
        }
    }
}

extension Stripe.Subscriptions: HTTP.Interface {}

extension Stripe.Subscriptions.Create.Input: JSON.Coded {}

extension Stripe.Subscriptions.Update.Input: JSON.Coded {}

extension Stripe.Subscriptions.Cancel.Input: JSON.Coded {}

extension Stripe.Subscriptions.Retrieve.Input: JSON.Coded {}
