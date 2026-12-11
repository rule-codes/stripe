public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Stripe {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var checkout: Stripe.Checkout.API { get }
        }
    }
}

extension Stripe.API: HTTP.Interface {}
