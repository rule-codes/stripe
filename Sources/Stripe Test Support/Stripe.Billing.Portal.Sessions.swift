public import Stripe

extension Stripe.Billing.Portal.Sessions {
    public static func holding() -> Self {
        Self(create: { input throws(Stripe.Failure) in
            Stripe.Billing.Portal.Session(
                id: "bps_test_1",
                url: IETF.RFC.`3986`.URI(unchecked: "https://billing.stripe.com/p/session/test_1"),
                customer: input.session.customer,
                returnURL: input.session.returnURL,
                livemode: false
            )
        })
    }
}
