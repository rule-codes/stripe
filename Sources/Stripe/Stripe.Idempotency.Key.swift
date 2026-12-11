public import IETF_RFC_9110
public import JSON

extension Stripe.Idempotency {
    @frozen public struct Key: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Stripe.Idempotency.Key: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Stripe.Idempotency.Key: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Stripe.Idempotency.Key: JSON.Coded {}

extension Stripe.Idempotency.Key {

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Idempotency-Key") }
}
