public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe.Checkout {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var sessions: Stripe.Checkout.Sessions { get }
        }
    }
}

extension Stripe.Checkout.API: HTTP.Interface {}
