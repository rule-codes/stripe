public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Details: Form.Coded, JSON.Coded, Hashable, Sendable {
        // swift-linter:disable:next raw concept
        // REASON: Stripe gives the address as the customer typed it, and a filter sends it back as written (https://docs.stripe.com/api/checkout/sessions/object).
        public var email: String?
        public var name: String?

        // swift-linter:disable:next raw concept
        // REASON: Stripe gives the address as the customer typed it, and a filter sends it back as written (https://docs.stripe.com/api/checkout/sessions/object).
        public init(email: String? = nil, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}
