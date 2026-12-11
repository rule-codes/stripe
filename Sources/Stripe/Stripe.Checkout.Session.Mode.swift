public import Form
public import JSON

extension Stripe.Checkout.Session {
    @frozen public enum Mode: String, Hashable, Sendable, CaseIterable {
        case payment
        case setup
        case subscription
    }
}

extension Stripe.Checkout.Session.Mode: JSON.Coded, Form.Coded {}
