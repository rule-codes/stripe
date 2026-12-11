extension Stripe {
    @frozen public enum Mode: String, Hashable, Sendable, CaseIterable {
        case live
        case test
    }
}

extension Stripe.Mode {
    // swift-linter:disable:next bool public parameter
    // REASON: the value is Stripe's own `livemode` member, read from an object or an event.
    public init(livemode: Bool) {
        self = livemode ? .live : .test
    }

    public init?(_ session: Stripe.Checkout.Session.ID) {
        if session.description.hasPrefix("cs_live_") {
            self = .live
        } else if session.description.hasPrefix("cs_test_") {
            self = .test
        } else {
            return nil
        }
    }
}
