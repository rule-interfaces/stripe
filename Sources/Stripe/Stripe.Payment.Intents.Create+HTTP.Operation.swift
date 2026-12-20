public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Payment.Intents.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v1/payment_intents"
        HTTP.Body.form(Stripe.Payment.Intent.Create.self)
        HTTP.Header.Field<HTTP.Router.Request, Stripe.Idempotency.Key>.Optional(Stripe.Idempotency.Key.field)
    }
}
