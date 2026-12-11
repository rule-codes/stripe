public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create.Item {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Price: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var currency: String
        public var unitAmount: Int64
        public var productData: Product

        public init(currency: String, unitAmount: Int64, productData: Product) {
            self.currency = currency
            self.unitAmount = unitAmount
            self.productData = productData
        }
    }
}
