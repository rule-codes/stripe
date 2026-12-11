public import JSON
public import JSON_Macros

extension Stripe.Error {
    @Coded
    @frozen public struct Envelope: JSON.Coded, Hashable, Sendable {
        public var error: Stripe.Error

        public init(error: Stripe.Error) {
            self.error = error
        }
    }
}
