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
        #expect(request.headers[.init(unchecked: "Stripe-Signature")].first?.text == signature.description)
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
