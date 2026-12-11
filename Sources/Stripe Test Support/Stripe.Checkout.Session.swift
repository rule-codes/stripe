public import Stripe

extension Stripe.Checkout.Session {
    public static func invented(_ number: Int) -> Self {
        Self(
            id: Stripe.Checkout.Session.ID("cs_test_\(number)"),
            created: 1_765_400_000 + Int64(number),
            livemode: false,
            mode: .payment,
            status: .complete,
            url: nil,
            metadata: ["order": "\(number)"]
        )
    }
}
