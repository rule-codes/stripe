public import Form
public import JSON

extension Stripe.Checkout.Session {
    @frozen public enum Status: String, Hashable, Sendable, CaseIterable {
        case open
        case complete
        case expired
    }
}

extension Stripe.Checkout.Session.Status: JSON.Coded, Form.Coded {}
