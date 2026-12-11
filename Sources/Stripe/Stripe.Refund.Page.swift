import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Refund {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var limit: Cardinal?
        public var startingAfter: Stripe.Identifier<Stripe.Refund>?
        @Absent([])
        public var expand: [Stripe.Each<Expansion>]

        public init(limit: Cardinal? = nil, startingAfter: Stripe.Identifier<Stripe.Refund>? = nil, expand: [Stripe.Each<Expansion>] = []) {
            self.limit = limit
            self.startingAfter = startingAfter
            self.expand = expand
        }
    }
}
