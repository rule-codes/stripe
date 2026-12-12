import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import Stripe
import Testing

extension Stripe.Webhook {
    @Suite
    struct Test {
        @Suite
        struct Integration {}
    }
}

extension Stripe.Webhook.Test.Integration {
    static let secret = "whsec_invented"

    static let payload = #"{"id":"evt_1","type":"checkout.session.completed","created":1765400000,"livemode":false,"data":{"object":{}}}"#

    static func served(into events: Interface.Recording<Stripe.Event>) -> Stripe.Webhook {
        Stripe.Webhook(deliver: { delivery throws(Stripe.Failure) in
            do throws(Stripe.Webhook.Failure) {
                let event = try delivery.event(secret: secret, at: 1_765_400_010)
                events.record(event)
            } catch {
                throw .refused(Stripe.Error(type: "invalid_request_error", message: "signature"), .badRequest)
            }
        })
    }

    @Test
    func `a signed delivery printed by the webhook's router is answered by the served interface`() async throws {
        let events = Interface.Recording<Stripe.Event>()
        let signature = Stripe.Webhook.Signature(of: Array(Self.payload.utf8), stamp: "1765400000", secret: Self.secret)
        let request = try Stripe.Webhook.router.request(for: .deliver(Self.payload, signature: signature))

        #expect(request.target.reference == "/webhook")
        #expect(request.headers[Stripe.Webhook.Signature.field].first?.text == signature.description)
        #expect(await HTTP.answer(request, with: Self.served(into: events)).status == .noContent)
        #expect(events.calls == [Stripe.Event(id: "evt_1", type: "checkout.session.completed", created: 1_765_400_000, livemode: false)])
    }

    @Test
    func `a delivery whose body was changed is refused and reaches no one`() async throws {
        let events = Interface.Recording<Stripe.Event>()
        let signature = Stripe.Webhook.Signature(of: Array(Self.payload.utf8), stamp: "1765400000", secret: Self.secret)
        let request = try Stripe.Webhook.router.request(for: .deliver(Self.payload + " ", signature: signature))

        #expect(await HTTP.answer(request, with: Self.served(into: events)).status == .badRequest)
        #expect(events.isEmpty)
    }
}

extension Stripe.Webhook.Test {
    @Suite
    struct Unit {}
}

extension Stripe.Webhook.Test.Unit {
    static let body = Array(#"{"id":"evt_1","type":"checkout.session.completed","livemode":false,"data":{"object":{"id":"cs_test_1"}}}"#.utf8)

    @Test
    func `the signature is HMAC-SHA256 of the stamp, a dot and the body, in lowercase hex`() {
        let signature = Stripe.Webhook.Signature(of: Array("{}".utf8), stamp: "1", secret: "k")

        #expect(signature.codes == ["3dd49b2593d0f9a349e9e71c4bde3e2b862c2be4003fe9b4ba81332029310158"])
        #expect(signature.description == "t=1,v1=" + signature.codes[0])
    }

    @Test
    func `a header without a stamp or a code, or with a stamp twice or not in digits, is missing its signature`() {
        let code = Stripe.Webhook.Signature(of: Self.body, stamp: "1800000000", secret: "whsec_invented").codes[0]
        for header in ["", "t=1800000000", "v1=\(code)", "t=,v1=\(code)", "t=18x,v1=\(code)", "t=1800000000,t=1800000000,v1=\(code)"] {
            #expect(throws: Stripe.Webhook.Failure.missing) { try Stripe.Webhook.Signature(header: header) }
        }
    }

    @Test
    func `one matching code among several verifies, with spaces around the parts`() throws {
        let code = Stripe.Webhook.Signature(of: Self.body, stamp: "1800000000", secret: "whsec_invented").codes[0]
        let signature = try Stripe.Webhook.Signature(header: "t=1800000000, v1=\(String(repeating: "0", count: 64)), v1=\(code), v0=x")

        #expect(signature.codes.count == 2)
        try signature.verify(Self.body, secret: "whsec_invented", at: 1_800_000_000)
    }
}
