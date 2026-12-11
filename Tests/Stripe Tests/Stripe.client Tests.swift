#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Stripe
    import Stripe_HTTP_Client
    import Stripe_Test_Support
    import Synchronization
    import Testing

    extension Stripe.Version {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension Stripe.Version.Test.Integration {
        @Test
        func `the client sends each call to Stripe's origin with the bearer key and the version`() async throws {
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = Stripe.API.served(.holding([.invented(1)]))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let stripe = Stripe.API(over: try Stripe.client(key: "sk_test_invented", version: "2025-03-31.basil", over: network))

            #expect(try await stripe.checkout.sessions.retrieve(id: "cs_test_1", expand: []) == .invented(1))
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.stripe.com/v1/checkout/sessions/cs_test_1")
            #expect(request.headers[.authorization].first?.text == "Bearer sk_test_invented")
            #expect(request.headers[.init(unchecked: "Stripe-Version")].first?.text == "2025-03-31.basil")
        }
    }
#endif
