public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Field: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var key: String
        public var label: Label
        public var type: Kind

        public init(key: String, label: Label, type: Kind) {
            self.key = key
            self.label = label
            self.type = type
        }
    }
}
