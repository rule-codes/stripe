extension Stripe {
    public protocol Listed: Identifiable {
        associatedtype Page: Stripe.Paging<ID>
    }
}
