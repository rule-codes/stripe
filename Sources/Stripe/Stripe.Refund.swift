public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Refund: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Refund>
        public var status: Status?
        public var paymentIntent: Stripe.Expandable<Stripe.Payment.Intent>?
        public var charge: Stripe.Expandable<Stripe.Charge>?

        public init(
            id: Stripe.Identifier<Refund>,
            status: Status? = nil,
            paymentIntent: Stripe.Expandable<Stripe.Payment.Intent>? = nil,
            charge: Stripe.Expandable<Stripe.Charge>? = nil
        ) {
            self.id = id
            self.status = status
            self.paymentIntent = paymentIntent
            self.charge = charge
        }
    }
}
