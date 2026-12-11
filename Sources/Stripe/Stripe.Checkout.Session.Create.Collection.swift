public import Form
public import JSON

extension Stripe.Checkout.Session.Create {
    @frozen public enum Collection: String, Hashable, Sendable, CaseIterable {
        case auto
        case required
    }
}

extension Stripe.Checkout.Session.Create.Collection: JSON.Coded, Form.Coded {}
