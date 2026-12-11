public import Form
public import JSON

extension Stripe.Checkout.Session.Create.Field {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case text
        case numeric
        case dropdown
    }
}

extension Stripe.Checkout.Session.Create.Field.Kind: JSON.Coded, Form.Coded {}
