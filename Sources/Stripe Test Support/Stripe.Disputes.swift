public import Stripe

extension Stripe.Disputes {
    public static func holding(_ disputes: [Stripe.Dispute]) -> Self {
        Self(list: { input throws(Stripe.Failure) in
            let start = input.page.startingAfter.flatMap { after in disputes.firstIndex { $0.id == after }.map { $0 + 1 } } ?? 0
            let rest = disputes[start...]
            let count = Int(clamping: input.page.limit ?? 10)
            return Stripe.List(data: Array(rest.prefix(count)), hasMore: rest.count > count)
        })
    }
}
