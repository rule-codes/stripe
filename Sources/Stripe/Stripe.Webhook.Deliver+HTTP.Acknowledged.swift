import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension Stripe.Webhook.Deliver: HTTP.Acknowledged {
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segment("webhook")
        HTTP.Content<HTTP.Router.Request, Swift.String.Coder>(Swift.String.Coder())
        HTTP.Header.Field<Stripe.Webhook.Signature>(Stripe.Webhook.Signature.field)
    }
}
