public import Form
public import JSON

extension Stripe {
    @frozen public struct Each<Expansion: RawRepresentable & Hashable & Sendable>: Hashable, Sendable where Expansion.RawValue == String {
        public let expansion: Expansion

        public init(_ expansion: Expansion) {
            self.expansion = expansion
        }
    }
}

extension Stripe.Each: RawRepresentable {
    public init?(rawValue: String) {
        guard rawValue.hasPrefix("data."), let expansion = Expansion(rawValue: String(rawValue.dropFirst(5))) else { return nil }
        self.init(expansion)
    }

    public var rawValue: String { "data." + expansion.rawValue }
}

extension Stripe.Each: JSON.Coded, Form.Coded {}
