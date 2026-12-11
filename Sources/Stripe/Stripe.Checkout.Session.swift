import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Session: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: ID
        public var created: Int64
        public var livemode: Bool
        public var mode: Mode
        public var status: Status?
        public var url: IETF.RFC.`3986`.URI?
        @Absent([:])
        public var metadata: [String: String]

        public init(
            id: ID,
            created: Int64,
            livemode: Bool,
            mode: Mode,
            status: Status?,
            url: IETF.RFC.`3986`.URI?,
            metadata: [String: String]
        ) {
            self.id = id
            self.created = created
            self.livemode = livemode
            self.mode = mode
            self.status = status
            self.url = url
            self.metadata = metadata
        }
    }
}
