public import JSON
public import JSON_Macros

extension Stripe.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Intent: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Intent>
        public var latestCharge: Stripe.Expandable<Stripe.Charge>?

        public init(id: Stripe.Identifier<Intent>, latestCharge: Stripe.Expandable<Stripe.Charge>? = nil) {
            self.id = id
            self.latestCharge = latestCharge
        }
    }
}
