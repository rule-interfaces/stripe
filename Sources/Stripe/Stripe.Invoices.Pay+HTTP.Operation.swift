public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Invoices.Pay: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invoices"
        \.id
        "pay"
        HTTP.Body.form(Stripe.Invoice.Pay.self)
    }
}
