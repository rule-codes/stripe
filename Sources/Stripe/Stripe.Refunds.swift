public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Refunds: Refunds.Interface, Sendable {
        public protocol Interface {
            func list(_ page: Stripe.Refund.Page) async throws(Stripe.Failure) -> Stripe.List<Stripe.Refund>
        }
    }
}

extension Stripe.Refunds: HTTP.Interface {}

extension Stripe.Refunds.List.Input: JSON.Coded {}
