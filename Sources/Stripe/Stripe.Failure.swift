public import IETF_RFC_9110

extension Stripe {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(Stripe.Error?, IETF.RFC.`9110`.Status)
        case unreachable
        case unreadable
    }
}
