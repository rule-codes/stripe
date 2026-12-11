extension Stripe.Refund.Page: Stripe.Paging {
    public func after(_ id: Stripe.Identifier<Stripe.Refund>) -> Self {
        Self(limit: limit, startingAfter: id, expand: expand)
    }
}
