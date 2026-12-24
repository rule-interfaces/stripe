public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Balance.Transactions.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v1/balance_transactions"
        HTTP.Query.form(Stripe.Balance.Transaction.Page.self, allowing: .unreserved)
    }
}
