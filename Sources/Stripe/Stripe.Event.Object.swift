public import JSON

extension Stripe.Event {
    @frozen public struct Object: Hashable, Sendable {
        public var json: JSON

        public init(_ json: JSON) {
            self.json = json
        }
    }
}

extension Stripe.Event.Object: JSON.Coded {
    public static var coder: Coder { .init() }
}
