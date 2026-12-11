public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe.Billing.Portal {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var sessions: Stripe.Billing.Portal.Sessions { get }
        }
    }
}

extension Stripe.Billing.Portal.API: HTTP.Interface {}
