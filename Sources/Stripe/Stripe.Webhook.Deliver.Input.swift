import Byte
import JSON

extension Stripe.Webhook.Deliver.Input {
    public func event(secret: String, at seconds: Int64, tolerance: Int64 = 300) throws(Stripe.Webhook.Failure) -> Stripe.Event {
        let body = Array(payload.utf8)
        try signature.verify(body, secret: secret, at: seconds, tolerance: tolerance)
        return try Stripe.Event(body)
    }
}
