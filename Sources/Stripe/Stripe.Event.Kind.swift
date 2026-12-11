extension Stripe.Event {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case completed = "checkout.session.completed"
        case succeeded = "checkout.session.async_payment_succeeded"
        case paid = "invoice.paid"
        case deleted = "customer.subscription.deleted"
        case refunded = "charge.refunded"
        case disputed = "charge.dispute.created"
    }
}
