public import Form
public import JSON

extension Stripe.Checkout.Session.Create.Item.Price.Recurring {
    @frozen public enum Interval: String, Hashable, Sendable, CaseIterable {
        case day
        case week
        case month
        case year
    }
}

extension Stripe.Checkout.Session.Create.Item.Price.Recurring.Interval: JSON.Coded, Form.Coded {}
