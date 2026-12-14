public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Account.Links.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v1/account_links"
        HTTP.Body.form(Stripe.Account.Link.Create.self)
    }
}
