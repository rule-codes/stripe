extension Stripe {
    public protocol Paging<ID>: Hashable, Sendable {
        associatedtype ID

        func after(_ id: ID) -> Self
    }
}
