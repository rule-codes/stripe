public import Form
public import JSON

extension Stripe.Checkout.Session.Create.Field.Label {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case custom
    }
}

extension Stripe.Checkout.Session.Create.Field.Label.Kind: JSON.Coded, Form.Coded {}
