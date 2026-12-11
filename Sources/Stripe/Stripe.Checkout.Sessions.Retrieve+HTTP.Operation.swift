import Form
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Checkout.Sessions.Retrieve: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segment("v1")
        HTTP.Segment("checkout")
        HTTP.Segment("sessions")
        HTTP.Segment.Value<Stripe.Checkout.Session.ID>()
        HTTP.Query.Form("expand", Form.Array(Stripe.Checkout.Session.Expansion.fields))
    }
}
