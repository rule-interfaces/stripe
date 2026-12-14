public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func create(
                _ account: Stripe.Account.Create,
                key: Stripe.Idempotency.Key?
            ) async throws(Stripe.Failure) -> Stripe.Account

            func retrieve(id: Stripe.Identifier<Stripe.Account>) async throws(Stripe.Failure) -> Stripe.Account
        }
    }
}

extension Stripe.Accounts: HTTP.Interface {}

extension Stripe.Accounts.Create.Input: JSON.Coded {}

extension Stripe.Accounts.Retrieve.Input: JSON.Coded {}
