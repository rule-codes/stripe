#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import HTTP_Client
    import Stripe
    import Stripe_HTTP_Client
    import Testing

    extension Allocations {
        static let network = HTTP.Client.answered { _ in IETF.RFC.`9110`.Message.Response<[Byte]>(status: .ok) }

        @Test
        func `Stripe.client(key:version:over:) adds the origin, the key and the version`() {
            // CEILING: http-client's HTTP.Client wraps its send in a new closure for the origin, the key and the version; the key and version fields are new strings.
            Self.record("Stripe.client(key:version:over:)", expected: 15) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Stripe.client(key: "sk_test_invented", version: "2025-03-31.basil", over: Self.network))
                } catch {}
            }
        }
    }
#endif
