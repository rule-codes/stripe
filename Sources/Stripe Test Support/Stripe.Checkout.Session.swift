public import Stripe

extension Stripe.Checkout.Session {
    public static func invented(_ number: Cardinal) -> Self {
        Self(
            id: Stripe.Checkout.Session.ID("cs_test_\(number)"),
            created: 1_765_400_000 + Int64(Int(clamping: number)),
            livemode: false,
            mode: .payment,
            status: .complete,
            url: nil,
            metadata: ["order": "\(number)"]
        )
    }
}
