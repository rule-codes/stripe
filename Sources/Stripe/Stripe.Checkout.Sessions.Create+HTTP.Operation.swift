public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Checkout.Sessions.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v1/checkout/sessions"
        HTTP.Body.form(Stripe.Checkout.Session.Create.self)
        HTTP.Header.Field<Stripe.Idempotency.Key>.Optional(Stripe.Idempotency.Key.field)
    }
}
