public import Stripe

extension Stripe.Checkout.Session.Create {
    public static var invented: Self {
        Self(
            mode: .payment,
            successURL: "https://example.com/thanks",
            cancelURL: "https://example.com/left",
            lineItems: [
                Item(priceData: Item.Price(currency: "eur", unitAmount: 1_500, productData: Item.Price.Product(name: "Licence")), quantity: 1)
            ],
            metadata: ["order": "7"]
        )
    }
}
