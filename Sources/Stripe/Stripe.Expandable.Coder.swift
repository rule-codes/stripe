public import JSON

extension Stripe.Expandable {
    @frozen public struct Coder: Sendable {
        public init() {}
    }
}

extension Stripe.Expandable.Coder: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Stripe.Expandable<Object>
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Stripe.Expandable<Object> {
        input.peek() == UInt8(ascii: "\"") ? .id(try Object.ID.deserialize(events: &input)) : .object(try Object.coder.parse(&input))
    }

    public func serialize(_ output: borrowing Stripe.Expandable<Object>, into buffer: inout [UInt8]) throws(JSON.Error) {
        switch copy output {
        case .id(let id): try JSON.Serialized<JSON>().serialize(Object.ID.serialize(id), into: &buffer)
        case .object(let object): try Object.coder.serialize(object, into: &buffer)
        }
    }
}
