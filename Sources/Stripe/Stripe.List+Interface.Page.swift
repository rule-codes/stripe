import Form
public import Interface
public import Interface_Walk
import JSON

extension Stripe.List: Interface.Page {
    public var elements: [Item] { data }

    public func next(after page: Stripe.Page<Item.ID>) -> Stripe.Page<Item.ID>? {
        guard hasMore, let last = data.last else { return nil }
        return Stripe.Page(limit: page.limit, startingAfter: last.id)
    }
}
