public import Form
public import JSON

extension Stripe.Checkout.Session {
    @frozen public enum Expansion: String, Hashable, Sendable, CaseIterable {
        case customer
        case lineItems = "line_items"
        case paymentIntent = "payment_intent"
        case charge = "payment_intent.latest_charge"
        case subscription
    }
}

extension Stripe.Checkout.Session.Expansion: JSON.Coded, Form.Coded {}
