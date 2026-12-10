public import IETF_RFC_9110
public import Stripe_API

extension Stripe.Client {
    public enum Failure: Swift.Error, Hashable, Sendable {
        case unsendable
        case unreachable
        case refused(IETF.RFC.`9110`.Status)
        case malformed
    }
}
