public import Form
public import JSON

extension Stripe.Checkout.Session.Create {
    @frozen public enum Creation: String, Hashable, Sendable, CaseIterable {
        case always
        case ifRequired = "if_required"
    }
}

extension Stripe.Checkout.Session.Create.Creation: JSON.Coded, Form.Coded {}
