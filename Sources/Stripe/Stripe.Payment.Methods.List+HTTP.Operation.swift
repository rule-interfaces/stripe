public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Payment.Methods.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v1/customers"
        \.customer
        "payment_methods"
        HTTP.Query.form(Stripe.Payment.Method.Page.self, allowing: .unreserved)
    }
}
