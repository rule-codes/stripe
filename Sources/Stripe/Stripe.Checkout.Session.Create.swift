import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Create: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var mode: Mode
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields success_url and cancel_url (https://docs.stripe.com/api/checkout/sessions/create).
        public var successURL: Destination
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields success_url and cancel_url (https://docs.stripe.com/api/checkout/sessions/create).
        public var cancelURL: IETF.RFC.`3986`.URI?
        @Absent([])
        public var lineItems: [Item]
        @Absent([:])
        public var metadata: [String: String]
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields billing_address_collection and tax_id_collection (https://docs.stripe.com/api/checkout/sessions/create).
        public var billingAddressCollection: Collection?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields billing_address_collection and tax_id_collection (https://docs.stripe.com/api/checkout/sessions/create).
        public var taxIDCollection: Toggle?
        @Absent([])
        public var customFields: [Field]
        public var subscriptionData: Subscription?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields customer_creation and invoice_creation (https://docs.stripe.com/api/checkout/sessions/create).
        public var customerCreation: Creation?
        // swift-linter:disable:next compound identifier
        // REASON: Stripe names these fields customer_creation and invoice_creation (https://docs.stripe.com/api/checkout/sessions/create).
        public var invoiceCreation: Toggle?
        public var managedPayments: Toggle?

        public init(
            mode: Mode,
            successURL: Destination,
            cancelURL: IETF.RFC.`3986`.URI?,
            lineItems: [Item],
            metadata: [String: String],
            billingAddressCollection: Collection? = nil,
            taxIDCollection: Toggle? = nil,
            customFields: [Field] = [],
            subscriptionData: Subscription? = nil,
            customerCreation: Creation? = nil,
            invoiceCreation: Toggle? = nil,
            managedPayments: Toggle? = nil
        ) {
            self.mode = mode
            self.successURL = successURL
            self.cancelURL = cancelURL
            self.lineItems = lineItems
            self.metadata = metadata
            self.billingAddressCollection = billingAddressCollection
            self.taxIDCollection = taxIDCollection
            self.customFields = customFields
            self.subscriptionData = subscriptionData
            self.customerCreation = customerCreation
            self.invoiceCreation = invoiceCreation
            self.managedPayments = managedPayments
        }
    }
}
