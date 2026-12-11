public import Stripe

extension Stripe.Refunds {
    public static func holding(_ refunds: [Stripe.Refund]) -> Self {
        Self(list: { input throws(Stripe.Failure) in
            let start = input.page.startingAfter.flatMap { after in refunds.firstIndex { $0.id == after }.map { $0 + 1 } } ?? 0
            let rest = refunds[start...]
            let count = Int(clamping: input.page.limit ?? 10)
            return Stripe.List(data: Array(rest.prefix(count)), hasMore: rest.count > count)
        })
    }
}
