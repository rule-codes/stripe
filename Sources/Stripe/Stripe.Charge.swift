public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Charge: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Charge>
        public var refunded: Bool
        public var disputed: Bool

        public init(id: Stripe.Identifier<Charge>, refunded: Bool, disputed: Bool) {
            self.id = id
            self.refunded = refunded
            self.disputed = disputed
        }
    }
}
