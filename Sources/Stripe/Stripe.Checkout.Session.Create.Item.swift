public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Item: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var price: Stripe.Identifier<Stripe.Price>?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields price and price_data (https://docs.stripe.com/api/checkout/sessions/create).
        public var priceData: Price?
        public var quantity: Cardinal?

        public init(price: Stripe.Identifier<Stripe.Price>? = nil, priceData: Price? = nil, quantity: Cardinal? = nil) {
            self.price = price
            self.priceData = priceData
            self.quantity = quantity
        }
    }
}
