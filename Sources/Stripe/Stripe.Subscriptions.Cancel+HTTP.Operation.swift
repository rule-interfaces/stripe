public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON

extension Stripe.Subscriptions.Cancel: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/subscriptions"
        \.id
    }
}
