#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe
    import Testing

    extension Allocations {
        static let refunds: [Stripe.Refund] = [Stripe.Refund(id: "re_1"), Stripe.Refund(id: "re_2")]
        static let refundList = Stripe.List<Stripe.Refund>(data: refunds, hasMore: true)
        static let refundPage = Stripe.Refund.Page()
        static let sessionPage = Stripe.Page<Stripe.Identifier<Stripe.Refund>>()
        static let chargeExpansion = Stripe.Each<Stripe.Refund.Expansion>(.charge)

        @Test
        func `Stripe.List.init(data:hasMore:) keeps the page`() {
            Self.record("Stripe.List.init(data:hasMore:)", expected: 0) {
                Benchmark.consume(Stripe.List<Stripe.Refund>(data: Self.refunds, hasMore: true))
            }
        }

        @Test
        func `Stripe.List.elements reads the items`() {
            Self.record("Stripe.List.elements", expected: 0) { Benchmark.consume(Self.refundList.elements) }
        }

        @Test
        func `Stripe.List.next(after:) asks for the page after the last item`() {
            Self.record("Stripe.List.next(after:)", expected: 0) { Benchmark.consume(Self.refundList.next(after: Self.refundPage)) }
        }

        @Test
        func `Stripe.Page.after(_:) asks for the page after an item`() {
            Self.record("Stripe.Page.after(_:)", expected: 0) { Benchmark.consume(Self.sessionPage.after("re_1")) }
        }

        @Test
        func `Stripe.Each.init(_:) expands each item`() {
            Self.record("Stripe.Each.init(_:)", expected: 0) { Benchmark.consume(Stripe.Each<Stripe.Refund.Expansion>(.charge)) }
        }

        @Test
        func `Stripe.Each.init(rawValue:) reads the expansion`() {
            Self.record("Stripe.Each.init(rawValue:)", expected: 0) {
                Benchmark.consume(Stripe.Each<Stripe.Refund.Expansion>(rawValue: "data.charge"))
            }
        }

        @Test
        func `Stripe.Each.rawValue writes the expansion`() {
            Self.record("Stripe.Each.rawValue", expected: 0) { Benchmark.consume(Self.chargeExpansion.rawValue) }
        }
    }
#endif
