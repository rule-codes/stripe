import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Billing.Meter.Event {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Named("event_name")
        public var name: String
        public var payload: [String: String]
        public var identifier: Stripe.Identifier<Stripe.Billing.Meter.Event>?
        public var timestamp: Int64?

        public init(
            name: String,
            payload: [String: String],
            identifier: Stripe.Identifier<Stripe.Billing.Meter.Event>? = nil,
            timestamp: Int64? = nil
        ) {
            self.name = name
            self.payload = payload
            self.identifier = identifier
            self.timestamp = timestamp
        }
    }
}
