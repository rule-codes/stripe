public import HTTP
public import HTTP_Router
import HTTP_Router_Interface
public import Stripe

extension Stripe.API {
    public static func holding(_ sessions: [Stripe.Checkout.Session]) -> Self {
        Self(checkout: Stripe.Checkout.API(sessions: .holding(sessions)))
    }

    public static func served(_ api: Stripe.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
