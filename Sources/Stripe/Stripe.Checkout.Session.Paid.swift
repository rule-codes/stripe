public import JSON

extension Stripe.Checkout.Session {
    @frozen public enum Paid: String, Hashable, Sendable, CaseIterable {
        case paid
        case unpaid
        case waived = "no_payment_required"
    }
}

extension Stripe.Checkout.Session.Paid: JSON.Coded {}
