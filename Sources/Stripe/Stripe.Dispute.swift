public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Dispute: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Dispute>
        public var paymentIntent: Stripe.Expandable<Stripe.Payment.Intent>?

        public init(id: Stripe.Identifier<Dispute>, paymentIntent: Stripe.Expandable<Stripe.Payment.Intent>? = nil) {
            self.id = id
            self.paymentIntent = paymentIntent
        }
    }
}
