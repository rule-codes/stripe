public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create.Item.Price {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Recurring: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var interval: Interval

        public init(interval: Interval) {
            self.interval = interval
        }
    }
}
