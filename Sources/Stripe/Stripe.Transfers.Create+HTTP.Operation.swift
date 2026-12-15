public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Transfers.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v1/transfers"
        HTTP.Body.form(Stripe.Transfer.Create.self)
        HTTP.Header.Field<HTTP.Router.Request, Stripe.Idempotency.Key>.Optional(Stripe.Idempotency.Key.field)
    }
}
