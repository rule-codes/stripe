extension Stripe.Checkout.Session.Page: Stripe.Paging {
    public func after(_ id: Stripe.Checkout.Session.ID) -> Self {
        Self(limit: limit, startingAfter: id, customerDetails: customerDetails, status: status, paymentIntent: paymentIntent, expand: expand)
    }
}
