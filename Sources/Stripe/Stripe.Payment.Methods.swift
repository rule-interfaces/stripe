public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe.Payment {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Methods: Methods.Interface, Sendable {
        public protocol Interface {
            func attach(
                id: Stripe.Identifier<Stripe.Payment.Method>,
                _ attach: Stripe.Payment.Method.Attach
            ) async throws(Stripe.Failure) -> Stripe.Payment.Method

            func retrieve(id: Stripe.Identifier<Stripe.Payment.Method>) async throws(Stripe.Failure) -> Stripe.Payment.Method

            func list(
                customer: Stripe.Identifier<Stripe.Customer>,
                _ page: Stripe.Payment.Method.Page
            ) async throws(Stripe.Failure) -> Stripe.List<Stripe.Payment.Method>
        }
    }
}

extension Stripe.Payment.Methods: HTTP.Interface {}

extension Stripe.Payment.Methods.Attach.Input: JSON.Coded {}

extension Stripe.Payment.Methods.Retrieve.Input: JSON.Coded {}

extension Stripe.Payment.Methods.List.Input: JSON.Coded {}
