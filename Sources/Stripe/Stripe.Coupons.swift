public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Coupons: Coupons.Interface, Sendable {
        public protocol Interface {
            func retrieve(id: Stripe.Identifier<Stripe.Coupon>) async throws(Stripe.Failure) -> Stripe.Coupon
        }
    }
}

extension Stripe.Coupons: HTTP.Interface {}

extension Stripe.Coupons.Retrieve.Input: JSON.Coded {}
