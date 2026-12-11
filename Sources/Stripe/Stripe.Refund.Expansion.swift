public import Form
public import JSON

extension Stripe.Refund {
    @frozen public enum Expansion: String, Hashable, Sendable, CaseIterable {
        case charge
        case paymentIntent = "payment_intent"
    }
}

extension Stripe.Refund.Expansion: JSON.Coded, Form.Coded {}
