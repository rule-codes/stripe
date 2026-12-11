public import JSON

extension Stripe.Refund {
    @frozen public enum Status: String, Hashable, Sendable, CaseIterable {
        case pending
        case requiresAction = "requires_action"
        case succeeded
        case failed
        case canceled
    }
}

extension Stripe.Refund.Status: JSON.Coded {}
