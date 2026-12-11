public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Item: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var priceData: Price
        public var quantity: Int

        public init(priceData: Price, quantity: Int) {
            self.priceData = priceData
            self.quantity = quantity
        }
    }
}
