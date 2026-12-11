public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Disputes: Disputes.Interface, Sendable {
        public protocol Interface {
            func list(_ page: Stripe.Dispute.Page) async throws(Stripe.Failure) -> Stripe.List<Stripe.Dispute>
        }
    }
}

extension Stripe.Disputes: HTTP.Interface {}

extension Stripe.Disputes.List.Input: JSON.Coded {}
