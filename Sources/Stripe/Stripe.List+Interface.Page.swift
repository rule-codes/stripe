import Form
public import Interface
public import Interface_Walk
import JSON

extension Stripe.List: Interface.Page {
    public var elements: [Item] { data }

    public func next(after page: Item.Page) -> Item.Page? {
        guard hasMore, let last = data.last else { return nil }
        return page.after(last.id)
    }
}
