import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Subscription: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Subscription>
        @Absent([:])
        public var metadata: [String: String]

        public init(id: Stripe.Identifier<Subscription>, metadata: [String: String] = [:]) {
            self.id = id
            self.metadata = metadata
        }
    }
}
