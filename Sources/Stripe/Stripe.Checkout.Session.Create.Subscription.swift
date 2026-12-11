import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session.Create {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Subscription: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Absent([:])
        public var metadata: [String: String]

        public init(metadata: [String: String] = [:]) {
            self.metadata = metadata
        }
    }
}
