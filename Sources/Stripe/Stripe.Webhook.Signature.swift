import IETF_RFC_2104
public import IETF_RFC_9110

extension Stripe.Webhook {
    @frozen public struct Signature: Hashable, Sendable {
        public let stamp: String
        public let codes: [String]

        public init(stamp: String, codes: [String]) {
            self.stamp = stamp
            self.codes = codes
        }
    }
}

extension Stripe.Webhook.Signature {
    public init(of body: [UInt8], stamp: String, secret: String) {
        var message: [UInt8] = []
        message.reserveCapacity(stamp.utf8.count + 1 + body.count)
        message.append(contentsOf: stamp.utf8)
        message.append(0x2E)
        message.append(contentsOf: body)
        let code = IETF.RFC.`2104`.HMAC(.sha256).code(for: message, key: Array(secret.utf8))
        var hex = ""
        hex.reserveCapacity(code.count * 2)
        for byte in code {
            hex.unicodeScalars.append(Stripe.Webhook.Signature.digit(byte >> 4))
            hex.unicodeScalars.append(Stripe.Webhook.Signature.digit(byte & 15))
        }
        self.init(stamp: stamp, codes: [hex])
    }

    public init(header: String?) throws(Stripe.Webhook.Failure) {
        guard let signature = header.flatMap({ Stripe.Webhook.Signature($0) }) else { throw .missing }
        self = signature
    }

    public func verify(_ body: [UInt8], secret: String, at seconds: Int64, tolerance: Int64 = 300) throws(Stripe.Webhook.Failure) {
        guard let sent = Int64(stamp) else { throw .missing }
        let expected = Stripe.Webhook.Signature(of: body, stamp: stamp, secret: secret).codes
        guard codes.contains(where: { code in expected.contains { Stripe.Webhook.Signature.same(code, $0) } }) else {
            throw .mismatch
        }
        guard abs(seconds - sent) <= tolerance else { throw .stale }
    }

    static func same(_ left: String, _ right: String) -> Bool {
        guard left.utf8.count == right.utf8.count else { return false }
        return zip(left.utf8, right.utf8).reduce(0) { $0 | ($1.0 ^ $1.1) } == 0
    }

    static func digit(_ value: UInt8) -> Unicode.Scalar {
        Unicode.Scalar(value < 10 ? 0x30 + value : 0x57 + value)
    }

    static func trimmed(_ text: Substring) -> String {
        let blank: (Character) -> Bool = { $0 == " " || $0 == "\t" }
        return text.contains(where: blank) ? String(text.filter { !blank($0) }) : String(text)
    }
}

extension Stripe.Webhook.Signature: LosslessStringConvertible {
    public init?(_ description: String) {
        var stamp: String?
        var codes: [String] = []
        var rest = description[...]
        while !rest.isEmpty {
            let end = rest.firstIndex(of: ",") ?? rest.endIndex
            let part = rest[..<end]
            rest = end == rest.endIndex ? rest[end...] : rest[rest.index(after: end)...]
            guard let equals = part.firstIndex(of: "=") else { continue }
            let name = Stripe.Webhook.Signature.trimmed(part[..<equals])
            let value = Stripe.Webhook.Signature.trimmed(part[part.index(after: equals)...])
            if name == "t" {
                guard stamp == nil, !value.isEmpty, value.utf8.allSatisfy({ $0 >= 0x30 && $0 <= 0x39 }) else { return nil }
                stamp = value
            }
            if name == "v1", !value.isEmpty { codes.append(value) }
        }
        guard let stamp, !codes.isEmpty else { return nil }
        self.init(stamp: stamp, codes: codes)
    }

    public var description: String {
        var text = "t="
        text.reserveCapacity(2 + stamp.utf8.count + codes.reduce(0) { $0 + 4 + $1.utf8.count })
        text += stamp
        for code in codes {
            text += ",v1="
            text += code
        }
        return text
    }
}

extension Stripe.Webhook.Signature {

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Stripe-Signature") }
}
