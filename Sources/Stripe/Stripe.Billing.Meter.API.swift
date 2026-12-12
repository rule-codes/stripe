public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe.Billing.Meter {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var events: Stripe.Billing.Meter.Events { get }
        }
    }
}

extension Stripe.Billing.Meter.API: HTTP.Interface {}
