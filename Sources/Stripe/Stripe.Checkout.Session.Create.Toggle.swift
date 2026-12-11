public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Toggle: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
