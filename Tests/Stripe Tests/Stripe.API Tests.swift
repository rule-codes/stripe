import Cardinal
import Command
import Command_Interface
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import Interface_Walk
import JSON
import MCP
import MCP_Interface
import Stripe
import Stripe_Test_Support
import Testing

extension Stripe.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension Stripe.API.Test.Unit {
    @Test
    func `a nested call is printed by the root's router and read back as the same call`() throws {
        let call = Stripe.API.Call.checkout(.sessions(.retrieve(id: "cs_test_1", expand: [.paymentIntent, .lineItems])))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v1/checkout/sessions/cs_test_1?expand%5B0%5D=payment_intent&expand%5B1%5D=line_items")
        #expect(try Stripe.API.router.call(for: request) == call)
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a session is created with its record as a form with bracket keys and the key as a header`() throws {
        let call = Stripe.API.Call.checkout(.sessions(.create(.invented, key: "order-7")))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1/checkout/sessions")
        #expect(
            text(request.content)
                == "mode=payment&success_url=https%3A%2F%2Fexample.com%2Fthanks&cancel_url=https%3A%2F%2Fexample.com%2Fleft"
                + "&line_items%5B0%5D%5Bprice_data%5D%5Bcurrency%5D=eur&line_items%5B0%5D%5Bprice_data%5D%5Bunit_amount%5D=1500"
                + "&line_items%5B0%5D%5Bprice_data%5D%5Bproduct_data%5D%5Bname%5D=Licence&line_items%5B0%5D%5Bquantity%5D=1"
                + "&metadata%5Border%5D=7"
        )
        #expect(request.headers[Stripe.Idempotency.Key.field].first?.text == "order-7")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `a page is the query of a list`() throws {
        let call = Stripe.API.Call.checkout(.sessions(.list(Stripe.Checkout.Session.Page(limit: 2, startingAfter: "cs_test_1"))))
        let request = try Stripe.API.router.request(for: call)

        #expect(request.target.reference == "/v1/checkout/sessions?limit=2&starting_after=cs_test_1")
        #expect(try Stripe.API.Laws.reads(call))
    }

    @Test
    func `the MCP tools of the root are named by the path to each operation`() {
        let tools = MCP.Server.Tool.tools(of: Stripe.API.holding([]))

        #expect(
            tools.map(\.definition.name) == [
                "checkout_sessions_update", "checkout_sessions_create", "checkout_sessions_retrieve", "checkout_sessions_list",
                "billing_portal_sessions_create", "billing_meter_events_create", "refunds_list", "disputes_list",
            ]
        )
    }

    @Test
    func `the subcommands of the contract are named by its operations`() {
        let subcommands = Command.Invocation.subcommands(of: Stripe.Checkout.Sessions.holding([])).map(\.name)

        #expect(subcommands == ["update", "create", "retrieve", "list"])
    }
}

extension Stripe.API.Test.Integration {
    @Test
    func `the root built over the served fake answers each call as the implementation does`() async throws {
        let stripe = Stripe.API(sending: Stripe.API.served(.holding([.invented(1), .invented(2)])))

        #expect(try await stripe.checkout.sessions.retrieve(id: "cs_test_2", expand: []) == .invented(2))
        #expect(try await stripe.checkout.sessions.create(.invented, key: "k1").url?.value == "https://checkout.stripe.com/c/pay/cs_test_k1")
        await #expect(throws: Stripe.Failure.refused(.missing("cs_test_9"), .notFound)) {
            try await stripe.checkout.sessions.retrieve(id: "cs_test_9", expand: [])
        }
    }

    @Test
    func `a call sent through the answer equals the implementation called directly`() async {
        let stripe = Stripe.API.holding([.invented(1)])
        let sessions = Interface.Path<Stripe.API, Stripe.API>.root
            .appending(Stripe.API.Structure.checkout.self)
            .appending(Stripe.Checkout.API.Structure.sessions.self)

        #expect(await Stripe.API.Laws.answers(Stripe.Checkout.Sessions.Retrieve.self, .init(id: "cs_test_1", expand: []), at: sessions, as: stripe))
        #expect(await Stripe.API.Laws.answers(Stripe.Checkout.Sessions.Retrieve.self, .init(id: "cs_test_9", expand: []), at: sessions, as: stripe))
        #expect(await Stripe.API.Laws.answers(Stripe.Checkout.Sessions.List.self, .init(Stripe.Checkout.Session.Page(limit: 1)), at: sessions, as: stripe))
    }

    @Test
    func `the walk over list reads every page`() async throws {
        let stripe = Stripe.API(sending: Stripe.API.served(.holding((1...5).map { Stripe.Checkout.Session.invented(Cardinal(UInt($0))) })))
        let limit = try #require(Interface.Walk.Limit(pages: 10, items: 100))
        let sessions = try await stripe.checkout.sessions.walk(Stripe.Checkout.Sessions.List.self, from: Stripe.Checkout.Session.Page(limit: 2), limit: limit)

        #expect(sessions == (1...5).map { Stripe.Checkout.Session.invented(Cardinal(UInt($0))) })
    }

    @Test
    func `the recording double of the root records each call as the root's call`() async throws {
        let recording = Interface.Recording<Stripe.API.Call>()
        let stripe = Stripe.API(answering: Interface.Recorded(Stripe.API.holding([.invented(1)]), in: recording))

        _ = try await stripe.checkout.sessions.retrieve(id: "cs_test_1", expand: [.customer])
        _ = try await stripe.checkout.sessions.list(Stripe.Checkout.Session.Page())

        #expect(recording.calls == [.checkout(.sessions(.retrieve(id: "cs_test_1", expand: [.customer]))), .checkout(.sessions(.list(Stripe.Checkout.Session.Page())))])
    }
}
