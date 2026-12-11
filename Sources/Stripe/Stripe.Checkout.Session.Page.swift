import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var limit: Cardinal?
        public var startingAfter: Stripe.Checkout.Session.ID?
        public var customerDetails: Details?
        public var status: Status?
        public var paymentIntent: Stripe.Identifier<Stripe.Payment.Intent>?
        @Absent([])
        public var expand: [Stripe.Each<Expansion>]

        public init(
            limit: Cardinal? = nil,
            startingAfter: Stripe.Checkout.Session.ID? = nil,
            customerDetails: Details? = nil,
            status: Status? = nil,
            paymentIntent: Stripe.Identifier<Stripe.Payment.Intent>? = nil,
            expand: [Stripe.Each<Expansion>] = []
        ) {
            self.limit = limit
            self.startingAfter = startingAfter
            self.customerDetails = customerDetails
            self.status = status
            self.paymentIntent = paymentIntent
            self.expand = expand
        }
    }
}
