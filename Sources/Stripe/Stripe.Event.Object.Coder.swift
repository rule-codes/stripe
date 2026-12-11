public import JSON

extension Stripe.Event.Object {
    @frozen public struct Coder: Sendable {
        public init() {}
    }
}

extension Stripe.Event.Object.Coder: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Output = Stripe.Event.Object
    public typealias Buffer = [UInt8]
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Stripe.Event.Object {
        Stripe.Event.Object(try JSON.Serialized<JSON>().parse(&input))
    }

    public func serialize(_ output: borrowing Stripe.Event.Object, into buffer: inout [UInt8]) throws(JSON.Error) {
        try JSON.Serialized<JSON>().serialize(output.json, into: &buffer)
    }
}
