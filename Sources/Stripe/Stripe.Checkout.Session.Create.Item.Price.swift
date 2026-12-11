public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create.Item {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Price: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var currency: ISO.`4217`.Code
        public var unitAmount: Int64
        public var productData: Product
        public var recurring: Recurring?

        public init(currency: ISO.`4217`.Code, unitAmount: Int64, productData: Product, recurring: Recurring? = nil) {
            self.currency = currency
            self.unitAmount = unitAmount
            self.productData = productData
            self.recurring = recurring
        }
    }
}
