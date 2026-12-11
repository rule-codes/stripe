import Form
import JSON

extension Stripe.Page: Stripe.Paging {
    public func after(_ id: ID) -> Self {
        Self(limit: limit, startingAfter: id)
    }
}
