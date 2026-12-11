import IETF_RFC_9110
public import Stripe

extension Stripe.Checkout.Sessions {
    public static func holding(_ sessions: [Stripe.Checkout.Session]) -> Self {
        Self(
            create: { input throws(Stripe.Failure) in
                guard !input.session.lineItems.isEmpty || input.session.mode == .setup else {
                    throw .refused(Stripe.Error(type: "invalid_request_error", message: "line_items", param: "line_items"), .badRequest)
                }
                let number = input.key?.description ?? "\(sessions.count + 1)"
                return Stripe.Checkout.Session(
                    id: Stripe.Checkout.Session.ID("cs_test_" + number),
                    created: 1_765_400_000,
                    livemode: false,
                    mode: input.session.mode,
                    status: .open,
                    url: IETF.RFC.`3986`.URI(unchecked: "https://checkout.stripe.com/c/pay/cs_test_" + number),
                    metadata: input.session.metadata
                )
            },
            retrieve: { input throws(Stripe.Failure) in
                guard let session = sessions.first(where: { $0.id == input.id }) else {
                    throw .refused(Stripe.Error.missing(input.id.description), .notFound)
                }
                return session
            },
            list: { input throws(Stripe.Failure) in
                let start = input.page.startingAfter.flatMap { after in sessions.firstIndex { $0.id == after }.map { $0 + 1 } } ?? 0
                let rest = sessions[start...]
                let count = Int(clamping: input.page.limit ?? 10)
                return Stripe.List(data: Array(rest.prefix(count)), hasMore: rest.count > count)
            }
        )
    }
}
