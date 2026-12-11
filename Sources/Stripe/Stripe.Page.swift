public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page<ID: Form.Coded & JSON.Coded & Hashable & Sendable>: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var limit: Int?
        public var startingAfter: ID?

        public init(limit: Int? = nil, startingAfter: ID? = nil) {
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}
