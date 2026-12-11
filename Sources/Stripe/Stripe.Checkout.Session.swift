import Coder_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Session: JSON.Coded, Hashable, Sendable, Identifiable {
        public var id: ID
        public var created: Int64
        public var livemode: Bool
        public var mode: Mode
        public var status: Status?
        public var url: IETF.RFC.`3986`.URI?
        @Absent([:])
        public var metadata: [String: String]
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields so (https://docs.stripe.com/api/checkout/sessions/object).
        public var paymentStatus: Paid?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields so (https://docs.stripe.com/api/checkout/sessions/object).
        public var paymentLink: Stripe.Expandable<Stripe.Payment.Link>?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields so (https://docs.stripe.com/api/checkout/sessions/object).
        public var paymentIntent: Stripe.Expandable<Stripe.Payment.Intent>?
        public var customer: Stripe.Expandable<Stripe.Customer>?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields so (https://docs.stripe.com/api/checkout/sessions/object).
        public var customerDetails: Details?
        public var amountTotal: Int64?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields so (https://docs.stripe.com/api/checkout/sessions/object).
        public var totalDetails: Totals?
        public var currency: Stripe.Currency?
        public var subscription: Stripe.Expandable<Stripe.Subscription>?
        @Absent([])
        public var customFields: [Field]

        public init(
            id: ID,
            created: Int64,
            livemode: Bool,
            mode: Mode,
            status: Status?,
            url: IETF.RFC.`3986`.URI?,
            metadata: [String: String],
            paymentStatus: Paid? = nil,
            paymentLink: Stripe.Expandable<Stripe.Payment.Link>? = nil,
            paymentIntent: Stripe.Expandable<Stripe.Payment.Intent>? = nil,
            customer: Stripe.Expandable<Stripe.Customer>? = nil,
            customerDetails: Details? = nil,
            amountTotal: Int64? = nil,
            totalDetails: Totals? = nil,
            currency: Stripe.Currency? = nil,
            subscription: Stripe.Expandable<Stripe.Subscription>? = nil,
            customFields: [Field] = []
        ) {
            self.id = id
            self.created = created
            self.livemode = livemode
            self.mode = mode
            self.status = status
            self.url = url
            self.metadata = metadata
            self.paymentStatus = paymentStatus
            self.paymentLink = paymentLink
            self.paymentIntent = paymentIntent
            self.customer = customer
            self.customerDetails = customerDetails
            self.amountTotal = amountTotal
            self.totalDetails = totalDetails
            self.currency = currency
            self.subscription = subscription
            self.customFields = customFields
        }
    }
}
