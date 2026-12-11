public import JSON
public import JSON_Macros

extension Stripe.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Link: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Link>

        public init(id: Stripe.Identifier<Link>) {
            self.id = id
        }
    }
}
