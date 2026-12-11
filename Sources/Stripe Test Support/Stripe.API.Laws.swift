public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import Interface
public import Stripe

extension Stripe.API {
    @frozen
    public enum Laws {}
}

extension Stripe.API.Laws {
    public static func reads(_ call: Stripe.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Stripe.API.router)
    }

    public static func answers<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        at path: Interface.Path<Stripe.API, Head.Owner>,
        as implementation: Stripe.API
    ) async -> Bool
    where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await HTTP.Law.answers(operation, input, at: path, as: implementation)
    }
}
