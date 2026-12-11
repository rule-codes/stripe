public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var checkout: Stripe.Checkout.API { get }
            var billing: Stripe.Billing.API { get }
            var refunds: Stripe.Refunds { get }
            var disputes: Stripe.Disputes { get }
        }
    }
}

extension Stripe.API: HTTP.Interface {}
