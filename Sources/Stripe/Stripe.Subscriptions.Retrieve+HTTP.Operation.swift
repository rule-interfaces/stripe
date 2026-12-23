import Form
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON

extension Stripe.Subscriptions.Retrieve: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v1/subscriptions"
        \.id
        HTTP.Query.Form("expand", Form.Array(Stripe.Subscription.Expansion.fields))
    }
}
