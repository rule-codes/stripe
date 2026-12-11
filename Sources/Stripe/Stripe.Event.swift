public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake)
    @frozen public struct Event: JSON.Coded, Hashable, Sendable {
        public var id: String
        public var type: String
        public var created: Int64
        public var livemode: Bool

        public init(id: String, type: String, created: Int64, livemode: Bool) {
            self.id = id
            self.type = type
            self.created = created
            self.livemode = livemode
        }
    }
}
