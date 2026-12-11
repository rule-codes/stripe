public import Stripe

extension Stripe.Checkout.Session.Create {
    public static var invented: Self {
        Self(
            mode: .payment,
            successURL: .init(IETF.RFC.`3986`.URI(unchecked: "https://example.com/thanks")),
            cancelURL: IETF.RFC.`3986`.URI(unchecked: "https://example.com/left"),
            lineItems: [
                Item(priceData: Item.Price(currency: Stripe.Currency(.eur), unitAmount: 1_500, productData: Item.Price.Product(name: "Licence")), quantity: 1)
            ],
            metadata: ["order": "7"]
        )
    }
}
