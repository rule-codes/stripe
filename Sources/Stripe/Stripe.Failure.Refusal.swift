import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Stripe.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Stripe.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Stripe.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Stripe.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        let envelope: Stripe.Error.Envelope?
        do throws(JSON.Error) {
            envelope = try input.content.map { content throws(JSON.Error) in try Stripe.Error.Envelope.coder.parse(content.span) }
        } catch {
            envelope = nil
        }
        input.content = nil
        return .refused(envelope?.error, input.status)
    }

    public func serialize(_ output: Stripe.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let error, let status) = output else { throw .unprintable }
        buffer.status = status
        buffer.headers.remove(.contentType)
        guard let error else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Stripe.Error.Envelope.coder.serialize(.init(error: error), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}
