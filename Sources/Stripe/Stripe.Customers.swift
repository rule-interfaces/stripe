public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Customers: Customers.Interface, Sendable {
        public protocol Interface {
            func update(
                id: Stripe.Identifier<Stripe.Customer>,
                _ update: Stripe.Customer.Update
            ) async throws(Stripe.Failure) -> Stripe.Customer

            func create(
                _ customer: Stripe.Customer.Create,
                key: Stripe.Idempotency.Key?
            ) async throws(Stripe.Failure) -> Stripe.Customer

            func retrieve(id: Stripe.Identifier<Stripe.Customer>) async throws(Stripe.Failure) -> Stripe.Customer
        }
    }
}

extension Stripe.Customers: HTTP.Interface {}

extension Stripe.Customers.Update.Input: JSON.Coded {}

extension Stripe.Customers.Create.Input: JSON.Coded {}

extension Stripe.Customers.Retrieve.Input: JSON.Coded {}
