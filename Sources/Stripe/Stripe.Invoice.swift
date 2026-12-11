public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Invoice: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: Stripe.Identifier<Invoice>
        public var amountPaid: Int64
        public var currency: Stripe.Currency
        public var totalExcludingTax: Int64?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        public var parent: Parent?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names this field subscription_details (https://docs.stripe.com/api/invoices/object).
        public var subscriptionDetails: Details?

        public init(
            id: Stripe.Identifier<Invoice>,
            amountPaid: Int64,
            currency: Stripe.Currency,
            totalExcludingTax: Int64? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            parent: Parent? = nil,
            subscriptionDetails: Details? = nil
        ) {
            self.id = id
            self.amountPaid = amountPaid
            self.currency = currency
            self.totalExcludingTax = totalExcludingTax
            self.subscription = subscription
            self.parent = parent
            self.subscriptionDetails = subscriptionDetails
        }
    }
}
