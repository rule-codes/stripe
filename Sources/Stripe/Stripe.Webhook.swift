public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Webhook: Webhook.Interface, Sendable {
        public protocol Interface {
            func deliver(_ payload: String, signature: Stripe.Webhook.Signature) async throws(Stripe.Failure)
        }
    }
}

extension Stripe.Webhook: HTTP.Interface {}
