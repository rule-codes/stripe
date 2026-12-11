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
        let code = IETF.RFC.`2104`.HMAC(.sha256).code(for: Array(stamp.utf8) + [0x2E] + body, key: Array(secret.utf8))
        self.init(stamp: stamp, codes: [code.map { byte in String(byte >> 4, radix: 16) + String(byte & 15, radix: 16) }.joined()])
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
        let (left, right) = (Array(left.utf8), Array(right.utf8))
        guard left.count == right.count else { return false }
        return zip(left, right).reduce(0) { $0 | ($1.0 ^ $1.1) } == 0
    }
}

extension Stripe.Webhook.Signature: LosslessStringConvertible {
    public init?(_ description: String) {
        var stamp: String?
        var codes: [String] = []
        for part in description.split(separator: ",") {
            let sides = part.split(separator: "=", maxSplits: 1).map { side in String(side.filter { $0 != " " && $0 != "\t" }) }
            guard sides.count == 2 else { continue }
            if sides[0] == "t" {
                guard stamp == nil, !sides[1].isEmpty, sides[1].utf8.allSatisfy({ $0 >= 0x30 && $0 <= 0x39 }) else { return nil }
                stamp = sides[1]
            }
            if sides[0] == "v1" { codes.append(sides[1]) }
        }
        guard let stamp, !codes.isEmpty else { return nil }
        self.init(stamp: stamp, codes: codes)
    }

    public var description: String {
        (["t=" + stamp] + codes.map { "v1=" + $0 }).joined(separator: ",")
    }
}

extension Stripe.Webhook.Signature {

    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "Stripe-Signature") }
}
