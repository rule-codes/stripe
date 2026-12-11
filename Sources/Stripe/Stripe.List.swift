public import Form
public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake)
    @frozen public struct List<Item: JSON.Coded & Stripe.Listed & Hashable & Sendable>: JSON.Coded, Hashable, Sendable
    where Item.ID: Form.Coded & JSON.Coded & Hashable & Sendable {
        public var data: [Item]
        public var hasMore: Bool

        public init(data: [Item], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}
