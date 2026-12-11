public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Disputes.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v1/disputes"
        HTTP.Query.form(Stripe.Dispute.Page.self, allowing: .unreserved)
    }
}
