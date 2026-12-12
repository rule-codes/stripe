import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Subscription: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Subscription>
        public var metadata: [String: String]?
        public var status: Status?
        public var customer: Stripe.Expandable<Stripe.Customer>?

        public init(
            id: Stripe.Identifier<Subscription>,
            metadata: [String: String]? = nil,
            status: Status? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil
        ) {
            self.id = id
            self.metadata = metadata
            self.status = status
            self.customer = customer
        }
    }
}
