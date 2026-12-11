public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Billing.Portal.Session {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var customer: Stripe.Identifier<Stripe.Customer>
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field return_url (https://docs.stripe.com/api/customer_portal/sessions/create).
        public var returnURL: IETF.RFC.`3986`.URI?

        public init(customer: Stripe.Identifier<Stripe.Customer>, returnURL: IETF.RFC.`3986`.URI? = nil) {
            self.customer = customer
            self.returnURL = returnURL
        }
    }
}
