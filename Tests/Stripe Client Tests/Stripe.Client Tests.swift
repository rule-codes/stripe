import Byte
import HTTP
import HTTP_Client
import IETF_RFC_3986
import IETF_RFC_9110
import ISO_4217
import Stripe_API
import Stripe_Client
import Testing

@Suite
struct `Stripe.Client Tests` {
    actor Asked {
        var requests: [IETF.RFC.`9110`.Message.Request<[Byte]>] = []
        func note(_ request: IETF.RFC.`9110`.Message.Request<[Byte]>) { requests.append(request) }
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: String, noting asked: Asked = Asked()) -> HTTP.Client {
        .answered { request in
            await asked.note(request)
            return .init(status: status, headers: [], content: [Byte](utf8: body))
        }
    }

    static let portal = Stripe.API.Billing.Portal.Session(customer: "cus_1", back: "https://example.com/account?a=b")

    @Test
    func `a portal session is posted as a form with the key as bearer, and its address comes back`() async throws {
        let asked = Asked()
        let client = Stripe.Client(key: "sk_test_invented", client: Self.answering(.ok, #"{"url":"https://billing.stripe.com/p/session/test_1"}"#, noting: asked))
        #expect(try await client.open(Self.portal).description == "https://billing.stripe.com/p/session/test_1")
        let request = try #require(await asked.requests.first)
        #expect(request.method == .post)
        #expect(request.target.reference == "https://api.stripe.com/v1/billing_portal/sessions")
        #expect(request.headers[.authorization].first?.rawValue == "Bearer sk_test_invented")
        #expect(request.headers[.contentType].first?.rawValue == "application/x-www-form-urlencoded")
        #expect(String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == "customer=cus_1&return_url=https%3A%2F%2Fexample.com%2Faccount%3Fa%3Db")
    }

    @Test
    func `a payment page is asked at the Checkout sessions path`() async throws {
        let asked = Asked()
        let client = Stripe.Client(key: "sk_test_invented", client: Self.answering(.ok, #"{"id":"cs_test_1","url":"https://checkout.stripe.com/c/pay/cs_test_1"}"#, noting: asked))
        let session = Stripe.API.Checkout.Session.Create(
            success: "https://example.com/thanks",
            cancel: "https://example.com/left",
            item: .init(name: "Licence", amount: 100, currency: try .init("EUR"))
        )
        #expect(try await client.open(session).description == "https://checkout.stripe.com/c/pay/cs_test_1")
        let request = try #require(await asked.requests.first)
        #expect(request.target.reference == "https://api.stripe.com/v1/checkout/sessions")
        #expect(String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self).hasPrefix("mode=payment&success_url=https%3A%2F%2Fexample.com%2Fthanks&"))
    }

    @Test
    func `any status but 200 is refused with that status`() async {
        let client = Stripe.Client(key: "sk_test_invented", client: Self.answering(.serviceUnavailable, ""))
        await #expect(throws: Stripe.Client.Failure.refused(.serviceUnavailable)) { try await client.open(Self.portal) }
    }

    @Test
    func `an answer that is not JSON, has no address or has one that is not https is malformed`() async {
        for body in ["", "not json", "{}", #"{"url":7}"#, #"{"url":"http://billing.stripe.com/p"}"#] {
            let client = Stripe.Client(key: "sk_test_invented", client: Self.answering(.ok, body))
            await #expect(throws: Stripe.Client.Failure.malformed) { try await client.open(Self.portal) }
        }
    }

    @Test
    func `a key that cannot be a header value is unsendable, and nothing is sent`() async {
        let asked = Asked()
        let client = Stripe.Client(key: "sk\r\nX: y", client: Self.answering(.ok, "{}", noting: asked))
        await #expect(throws: Stripe.Client.Failure.unsendable) { try await client.open(Self.portal) }
        #expect(await asked.requests.isEmpty)
    }
}
