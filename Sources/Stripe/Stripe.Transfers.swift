public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Transfers: Transfers.Interface, Sendable {
        public protocol Interface {
            func create(
                _ transfer: Stripe.Transfer.Create,
                key: Stripe.Idempotency.Key?
            ) async throws(Stripe.Failure) -> Stripe.Transfer
        }
    }
}

extension Stripe.Transfers: HTTP.Interface {}

extension Stripe.Transfers.Create.Input: JSON.Coded {}
