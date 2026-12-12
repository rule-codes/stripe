public import JSON

extension Stripe.Subscription {
    @frozen public enum Status: String, Hashable, Sendable, CaseIterable {
        case incomplete
        case expired = "incomplete_expired"
        case trialing
        case active
        case overdue = "past_due"
        case canceled
        case unpaid
        case paused
    }
}

extension Stripe.Subscription.Status: JSON.Coded {}
