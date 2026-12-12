public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create.Item.Price {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Product: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var name: String
        public var taxCode: String?

        public init(name: String, taxCode: String? = nil) {
            self.name = name
            self.taxCode = taxCode
        }
    }
}
