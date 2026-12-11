public import JSON
public import JSON_Macros

extension Stripe.Billing.Portal {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Session: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Session>
        public var url: IETF.RFC.`3986`.URI
        public var customer: Stripe.Identifier<Stripe.Customer>?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field return_url (https://docs.stripe.com/api/customer_portal/sessions/object).
        public var returnURL: IETF.RFC.`3986`.URI?
        public var livemode: Bool?

        public init(
            id: Stripe.Identifier<Session>,
            url: IETF.RFC.`3986`.URI,
            customer: Stripe.Identifier<Stripe.Customer>? = nil,
            returnURL: IETF.RFC.`3986`.URI? = nil,
            livemode: Bool? = nil
        ) {
            self.id = id
            self.url = url
            self.customer = customer
            self.returnURL = returnURL
            self.livemode = livemode
        }
    }
}
