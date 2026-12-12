#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import Stripe
    import Testing

    extension Allocations {
        static let refusedError = Stripe.Error(type: "card_error", code: "card_declined")
        static let refusedResponse: HTTP.Router.Response = {
            var response = HTTP.Router.Response(status: .badRequest)
            response.content = Array(#"{"error":{"type":"card_error","code":"card_declined"}}"#.utf8).map(Byte.init(bitPattern:))
            return response
        }()

        @Test
        func `Stripe.Failure.unreachable(_:) drops the error`() {
            Self.record("Stripe.Failure.unreachable(_:)", expected: 0) { Benchmark.consume(Stripe.Failure.unreachable(HTTP.Router.Error.mismatch)) }
        }

        @Test
        func `Stripe.Failure.unreadable(_:) drops the error`() {
            Self.record("Stripe.Failure.unreadable(_:)", expected: 0) { Benchmark.consume(Stripe.Failure.unreadable(.mismatch)) }
        }

        @Test
        func `Stripe.Failure.Refusal.parse(_:) reads the error of a refused call`() {
            Self.record("Stripe.Failure.Refusal.parse(_:)", expected: 0) {
                var input = Self.refusedResponse
                do throws(HTTP.Router.Error) { Benchmark.consume(try Stripe.Failure.refusal.parse(&input)) } catch {}
            }
        }

        @Test
        func `Stripe.Failure.Refusal.serialize(_:into:) writes the error of a refused call`() {
            // CEILING: the error is written as text, copied to bytes, and the content type is added to the response's header fields.
            Self.record("Stripe.Failure.Refusal.serialize(_:into:)", expected: 5) {
                var buffer = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try Stripe.Failure.refusal.serialize(.refused(Self.refusedError, .badRequest), into: &buffer) } catch {}
                Benchmark.consume(buffer)
            }
        }
    }
#endif
