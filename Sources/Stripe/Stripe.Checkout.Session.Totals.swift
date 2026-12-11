public import JSON
public import JSON_Macros

extension Stripe.Checkout.Session {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Totals: JSON.Coded, Hashable, Sendable {
        public var amountTax: Int64?

        public init(amountTax: Int64? = nil) {
            self.amountTax = amountTax
        }
    }
}
