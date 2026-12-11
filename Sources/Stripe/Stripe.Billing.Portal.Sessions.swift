public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe.Billing.Portal {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(_ session: Stripe.Billing.Portal.Session.Create) async throws(Stripe.Failure) -> Stripe.Billing.Portal.Session
        }
    }
}

extension Stripe.Billing.Portal.Sessions: HTTP.Interface {}

extension Stripe.Billing.Portal.Sessions.Create.Input: JSON.Coded {}
