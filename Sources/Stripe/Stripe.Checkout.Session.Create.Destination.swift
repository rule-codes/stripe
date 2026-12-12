public import Form
public import JSON

extension Stripe.Checkout.Session.Create {
    @frozen public struct Destination: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Stripe.Checkout.Session.Create.Destination {
    public static var placeholder: String { "{CHECKOUT_SESSION_ID}" }

    public init(_ address: IETF.RFC.`3986`.URI) {
        self.init(rawValue: address.value)
    }

    public init(sessionAfter address: IETF.RFC.`3986`.URI) {
        self.init(rawValue: address.value + Self.placeholder)
    }

    public init(_ address: IETF.RFC.`3986`.URI, session parameter: String) {
        var text = address.value
        text.reserveCapacity(text.utf8.count + 2 + parameter.utf8.count + Self.placeholder.utf8.count)
        text += text.contains("?") ? "&" : "?"
        text += parameter
        text += "="
        text += Self.placeholder
        self.init(rawValue: text)
    }
}

extension Stripe.Checkout.Session.Create.Destination: JSON.Coded, Form.Coded {}
