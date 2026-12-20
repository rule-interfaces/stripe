public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Customers.Update: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v1/customers"
        \.id
        HTTP.Body.form(Stripe.Customer.Update.self)
    }
}
