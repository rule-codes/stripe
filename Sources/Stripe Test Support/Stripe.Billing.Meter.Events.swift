public import Stripe

extension Stripe.Billing.Meter.Events {
    public static func holding() -> Self {
        Self(create: { input throws(Stripe.Failure) in
            Stripe.Billing.Meter.Event(
                identifier: input.event.identifier ?? "identifier_test_1",
                name: input.event.name,
                payload: input.event.payload,
                timestamp: input.event.timestamp ?? 1_765_400_000,
                created: 1_765_400_000,
                livemode: false
            )
        })
    }
}
