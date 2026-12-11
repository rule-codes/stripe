public import JSON
public import JSON_Macros

extension Stripe.Event {
    @Coded(keys: .snake)
    @frozen public struct Data: JSON.Coded, Hashable, Sendable {
        public var object: Object

        public init(object: Object) {
            self.object = object
        }
    }
}
