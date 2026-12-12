public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe.Billing {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var portal: Stripe.Billing.Portal.API { get }
            var meter: Stripe.Billing.Meter.API { get }
        }
    }
}

extension Stripe.Billing.API: HTTP.Interface {}
