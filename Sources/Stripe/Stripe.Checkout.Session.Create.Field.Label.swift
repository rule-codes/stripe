public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create.Field {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Label: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var type: Kind
        public var custom: String

        public init(type: Kind, custom: String) {
            self.type = type
            self.custom = custom
        }
    }
}
