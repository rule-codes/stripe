public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Stripe.Checkout {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func update(
                id: Stripe.Checkout.Session.ID,
                _ update: Stripe.Checkout.Session.Update
            ) async throws(Stripe.Failure) -> Stripe.Checkout.Session

            func create(
                _ session: Stripe.Checkout.Session.Create,
                key: Stripe.Idempotency.Key?
            ) async throws(Stripe.Failure) -> Stripe.Checkout.Session

            func retrieve(
                id: Stripe.Checkout.Session.ID,
                expand: [Stripe.Checkout.Session.Expansion]
            ) async throws(Stripe.Failure) -> Stripe.Checkout.Session

            func list(
                _ page: Stripe.Checkout.Session.Page
            ) async throws(Stripe.Failure) -> Stripe.List<Stripe.Checkout.Session>
        }
    }
}

extension Stripe.Checkout.Sessions: HTTP.Interface {}

extension Stripe.Checkout.Sessions.Create.Input: JSON.Coded {}

extension Stripe.Checkout.Sessions.Retrieve.Input: JSON.Coded {}

extension Stripe.Checkout.Sessions.Update.Input: JSON.Coded {}

extension Stripe.Checkout.Sessions.List.Input: JSON.Coded {}
