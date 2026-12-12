public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Stripe.Billing.Meter.Events.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/meter_events"
        HTTP.Body.form(Stripe.Billing.Meter.Event.Create.self)
        HTTP.Header.Field<Stripe.Idempotency.Key>.Optional(Stripe.Idempotency.Key.field)
    }
}
