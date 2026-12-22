public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe.Payment {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Intents: Intents.Interface, Sendable {
        public protocol Interface {
            func confirm(
                id: Stripe.Identifier<Stripe.Payment.Intent>,
                _ confirm: Stripe.Payment.Intent.Confirm
            ) async throws(Stripe.Failure) -> Stripe.Payment.Intent

            func create(
                _ intent: Stripe.Payment.Intent.Create,
                key: Stripe.Idempotency.Key?
            ) async throws(Stripe.Failure) -> Stripe.Payment.Intent

            func retrieve(
                id: Stripe.Identifier<Stripe.Payment.Intent>,
                expand: [Stripe.Payment.Intent.Expansion]
            ) async throws(Stripe.Failure) -> Stripe.Payment.Intent
        }
    }
}

extension Stripe.Payment.Intents: HTTP.Interface {}

extension Stripe.Payment.Intents.Confirm.Input: JSON.Coded {}

extension Stripe.Payment.Intents.Create.Input: JSON.Coded {}

extension Stripe.Payment.Intents.Retrieve.Input: JSON.Coded {}
