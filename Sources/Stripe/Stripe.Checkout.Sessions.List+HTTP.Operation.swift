public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Checkout.Sessions.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "v1/checkout/sessions"
        HTTP.Query.form(Stripe.Checkout.Session.Page.self, allowing: .unreserved)
    }
}
