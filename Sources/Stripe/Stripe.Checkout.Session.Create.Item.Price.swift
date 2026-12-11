public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create.Item {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Price: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var currency: Stripe.Currency
        public var unitAmount: Int64
        public var productData: Product
        public var recurring: Recurring?

        public init(currency: Stripe.Currency, unitAmount: Int64, productData: Product, recurring: Recurring? = nil) {
            self.currency = currency
            self.unitAmount = unitAmount
            self.productData = productData
            self.recurring = recurring
        }
    }
}
