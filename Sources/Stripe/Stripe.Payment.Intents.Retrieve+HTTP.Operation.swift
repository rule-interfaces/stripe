public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON

extension Stripe.Payment.Intents.Retrieve: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v1/payment_intents"
        \.id
    }
}
