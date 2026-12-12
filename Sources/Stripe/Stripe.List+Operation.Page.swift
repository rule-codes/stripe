import Form
public import Interface
import JSON
public import Operation_Walk

extension Stripe.List: Operation.Page {
    public var elements: [Item] { data }

    @inlinable
    public func next(after page: Item.Page) -> Item.Page? {
        guard hasMore, let last = data.last else { return nil }
        return page.after(last.id)
    }
}
