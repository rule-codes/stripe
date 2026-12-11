public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Customer: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Customer>
        // swift-linter:disable:next raw concept
        // REASON: Stripe gives the address as the customer typed it, and a filter sends it back as written (https://docs.stripe.com/api/checkout/sessions/object).
        public var email: String?
        public var name: String?

        // swift-linter:disable:next raw concept
        // REASON: Stripe gives the address as the customer typed it, and a filter sends it back as written (https://docs.stripe.com/api/checkout/sessions/object).
        public init(id: Stripe.Identifier<Customer>, email: String? = nil, name: String? = nil) {
            self.id = id
            self.email = email
            self.name = name
        }
    }
}
