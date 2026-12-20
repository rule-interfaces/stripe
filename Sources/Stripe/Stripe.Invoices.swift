public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            func list(_ page: Stripe.Invoice.Page) async throws(Stripe.Failure) -> Stripe.List<Stripe.Invoice>

            func retrieve(
                id: Stripe.Identifier<Stripe.Invoice>,
                expand: [Stripe.Invoice.Expansion]
            ) async throws(Stripe.Failure) -> Stripe.Invoice

            func preview(_ preview: Stripe.Invoice.Preview) async throws(Stripe.Failure) -> Stripe.Invoice

            func pay(
                id: Stripe.Identifier<Stripe.Invoice>,
                _ pay: Stripe.Invoice.Pay
            ) async throws(Stripe.Failure) -> Stripe.Invoice
        }
    }
}

extension Stripe.Invoices: HTTP.Interface {}

extension Stripe.Invoices.List.Input: JSON.Coded {}

extension Stripe.Invoices.Retrieve.Input: JSON.Coded {}

extension Stripe.Invoices.Preview.Input: JSON.Coded {}

extension Stripe.Invoices.Pay.Input: JSON.Coded {}
