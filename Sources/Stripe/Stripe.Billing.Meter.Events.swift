public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe.Billing.Meter {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func create(
                _ event: Stripe.Billing.Meter.Event.Create,
                key: Stripe.Idempotency.Key?
            ) async throws(Stripe.Failure) -> Stripe.Billing.Meter.Event
        }
    }
}

extension Stripe.Billing.Meter.Events: HTTP.Interface {}

extension Stripe.Billing.Meter.Events.Create.Input: JSON.Coded {}
