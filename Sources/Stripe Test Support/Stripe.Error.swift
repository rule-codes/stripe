public import Stripe

extension Stripe.Error {
    public static func missing(_ id: String) -> Self {
        Self(type: "invalid_request_error", code: "resource_missing", message: "No such checkout.session: '\(id)'", param: "id")
    }
}
