public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Billing.Portal.Sessions.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing_portal/sessions"
        HTTP.Body.form(Stripe.Billing.Portal.Session.Create.self)
    }
}
