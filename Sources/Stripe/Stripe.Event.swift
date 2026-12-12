import Byte
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake)
    @frozen public struct Event: JSON.Coded, Hashable, Sendable {
        public var id: String
        public var type: String
        public var created: Int64
        public var livemode: Bool
        public var data: Data

        public init(id: String, type: String, created: Int64, livemode: Bool, data: Data = Data(object: .init(.object([])))) {
            self.id = id
            self.type = type
            self.created = created
            self.livemode = livemode
            self.data = data
        }
    }
}

extension Stripe.Event {
    public var kind: Kind? { Kind(rawValue: type) }

    public func object<Object: JSON.Serializable>(_ type: Object.Type = Object.self) throws(JSON.Error) -> Object {
        try Object.deserialize(data.object.json)
    }
}

extension Stripe.Event {
    public init(_ body: [UInt8]) throws(Stripe.Webhook.Failure) {
        do throws(JSON.Error) {
            self = try body.span.bytes { (bytes: borrowing Swift.Span<Byte>) throws(JSON.Error) in try Stripe.Event.coder.parse(bytes) }
        } catch {
            throw .unreadable
        }
    }
}
