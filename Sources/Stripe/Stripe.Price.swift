public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Price: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Price>

        public init(id: Stripe.Identifier<Price>) {
            self.id = id
        }
    }
}
