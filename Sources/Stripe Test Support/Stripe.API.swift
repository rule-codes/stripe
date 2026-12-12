public import Stripe

extension Stripe.API {
    public static func holding(
        _ sessions: [Stripe.Checkout.Session],
        refunds: [Stripe.Refund] = [],
        disputes: [Stripe.Dispute] = []
    ) -> Self {
        Self(
            checkout: Stripe.Checkout.API(sessions: .holding(sessions)),
            billing: Stripe.Billing.API(
                portal: Stripe.Billing.Portal.API(sessions: .holding()),
                meter: Stripe.Billing.Meter.API(events: .holding())
            ),
            refunds: .holding(refunds),
            disputes: .holding(disputes)
        )
    }

    public static func served(_ api: Stripe.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
