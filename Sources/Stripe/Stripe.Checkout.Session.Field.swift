public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Field: JSON.Coded, Hashable, Sendable {
        public var key: String
        public var text: Text?

        public init(key: String, text: Text? = nil) {
            self.key = key
            self.text = text
        }
    }
}
