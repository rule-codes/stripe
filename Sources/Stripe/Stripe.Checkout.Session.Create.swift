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
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields success_url and cancel_url (https://docs.stripe.com/api/checkout/sessions/create).
        public var successURL: IETF.RFC.`3986`.URI
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields success_url and cancel_url (https://docs.stripe.com/api/checkout/sessions/create).
        public var cancelURL: IETF.RFC.`3986`.URI?
        @Absent([])
        public var lineItems: [Item]
        @Absent([:])
        public var metadata: [String: String]

        public init(mode: Mode, successURL: IETF.RFC.`3986`.URI, cancelURL: IETF.RFC.`3986`.URI?, lineItems: [Item], metadata: [String: String]) {
            self.mode = mode
            self.successURL = successURL
            self.cancelURL = cancelURL
            self.lineItems = lineItems
            self.metadata = metadata
        }
    }
}
