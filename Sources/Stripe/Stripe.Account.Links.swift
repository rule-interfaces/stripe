public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe.Account {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Links: Links.Interface, Sendable {
        public protocol Interface {
            func create(_ link: Stripe.Account.Link.Create) async throws(Stripe.Failure) -> Stripe.Account.Link
        }
    }
}

extension Stripe.Account.Links: HTTP.Interface {}

extension Stripe.Account.Links.Create.Input: JSON.Coded {}
