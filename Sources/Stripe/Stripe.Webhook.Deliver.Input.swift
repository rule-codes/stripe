import Byte
import JSON

extension Stripe.Webhook.Deliver.Input {
    public func event(secret: String, at seconds: Int64, tolerance: Int64 = 300) throws(Stripe.Webhook.Failure) -> Stripe.Event {
        let body = Array(payload.utf8)
        guard let sent = Int64(signature.stamp) else { throw .missing }
        let expected = Stripe.Webhook.Signature(of: body, stamp: signature.stamp, secret: secret).codes
        guard signature.codes.contains(where: { code in expected.contains { Stripe.Webhook.Signature.same(code, $0) } }) else {
            throw .mismatch
        }
        guard abs(seconds - sent) <= tolerance else { throw .stale }
        let bytes = body.map(Byte.init(bitPattern:))
        do throws(JSON.Error) {
            return try Stripe.Event.coder.parse(bytes.span)
        } catch {
            throw .unreadable
        }
    }
}
