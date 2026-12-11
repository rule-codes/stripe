import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Details: JSON.Coded, Hashable, Sendable {
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        @Absent([:])
        public var metadata: [String: String]

        public init(subscription: Stripe.Expandable<Stripe.Subscription>? = nil, metadata: [String: String] = [:]) {
            self.subscription = subscription
            self.metadata = metadata
        }
    }
}
