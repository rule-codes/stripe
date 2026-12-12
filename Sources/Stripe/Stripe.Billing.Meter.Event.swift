import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Billing.Meter {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Event: JSON.Coded, Hashable, Sendable, Identifiable {
        public var identifier: Stripe.Identifier<Event>
        @Named("event_name")
        public var name: String
        public var payload: [String: String]
        public var timestamp: Int64
        public var created: Int64
        public var livemode: Bool

        public init(
            identifier: Stripe.Identifier<Event>,
            name: String,
            payload: [String: String],
            timestamp: Int64,
            created: Int64,
            livemode: Bool
        ) {
            self.identifier = identifier
            self.name = name
            self.payload = payload
            self.timestamp = timestamp
            self.created = created
            self.livemode = livemode
        }
    }
}

extension Stripe.Billing.Meter.Event {
    public var id: Stripe.Identifier<Self> { identifier }
}
