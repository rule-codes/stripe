public import JSON
public import JSON_Macros

extension Stripe.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Parent: JSON.Coded, Hashable, Sendable {
        public var subscriptionDetails: Stripe.Invoice.Details?

        public init(subscriptionDetails: Stripe.Invoice.Details? = nil) {
            self.subscriptionDetails = subscriptionDetails
        }
    }
}
