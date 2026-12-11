public import IETF_RFC_9110

extension Stripe {
    @frozen public struct Version: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Stripe.Version: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Stripe.Version: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Stripe.Version {

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Stripe-Version") }
}
