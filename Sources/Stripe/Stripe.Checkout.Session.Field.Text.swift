public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Field {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Text: JSON.Coded, Hashable, Sendable {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}
