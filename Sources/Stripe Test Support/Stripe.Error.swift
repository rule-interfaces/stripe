public import Stripe

extension Stripe.Error {
    public static func missing(_ id: String, kind: String = "checkout.session") -> Self {
        Self(type: "invalid_request_error", code: "resource_missing", message: "No such \(kind): '\(id)'", param: "id")
    }
}
