public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Prices: Prices.Interface, Sendable {
        public protocol Interface {
            func list(_ page: Stripe.Price.Page) async throws(Stripe.Failure) -> Stripe.List<Stripe.Price>
        }
    }
}

extension Stripe.Prices: HTTP.Interface {}

extension Stripe.Prices.List.Input: JSON.Coded {}
