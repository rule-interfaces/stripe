public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe.Balance {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func list(
                _ page: Stripe.Balance.Transaction.Page
            ) async throws(Stripe.Failure) -> Stripe.List<Stripe.Balance.Transaction>
        }
    }
}

extension Stripe.Balance.Transactions: HTTP.Interface {}

extension Stripe.Balance.Transactions.List.Input: JSON.Coded {}
