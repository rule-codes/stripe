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
        let json = try JSON.Serialized<JSON>().parse(&input)
        return json.isString ? .id(try Object.ID.deserialize(json)) : .object(try Object.deserialize(json))
    }

    public func serialize(_ output: borrowing Stripe.Expandable<Object>, into buffer: inout [UInt8]) throws(JSON.Error) {
        let json: JSON =
            switch copy output {
            case .id(let id): Object.ID.serialize(id)
            case .object(let object): Object.serialize(object)
            }
        try JSON.Serialized<JSON>().serialize(json, into: &buffer)
    }
}
