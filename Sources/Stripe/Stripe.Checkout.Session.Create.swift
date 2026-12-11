import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var mode: Mode
        public var successURL: String
        public var cancelURL: String?
        @Absent([])
        public var lineItems: [Item]
        @Absent([:])
        public var metadata: [String: String]

        public init(mode: Mode, successURL: String, cancelURL: String?, lineItems: [Item], metadata: [String: String]) {
            self.mode = mode
            self.successURL = successURL
            self.cancelURL = cancelURL
            self.lineItems = lineItems
            self.metadata = metadata
        }
    }
}
