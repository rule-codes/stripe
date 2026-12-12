#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe
    import Testing

    extension Allocations {
        static let meterPayload: [String: String] = ["value": "1"]
        static let meterEvent = Stripe.Billing.Meter.Event(identifier: "mev_1", name: "calls", payload: meterPayload, timestamp: 1, created: 1, livemode: false)
        static let subscriptionMetadata: [String: String] = ["sale": "grant"]

        @Test
        func `Stripe.Billing.Meter.Event.init(identifier:name:payload:timestamp:created:livemode:) keeps the event`() {
            Self.record("Stripe.Billing.Meter.Event.init(identifier:name:payload:timestamp:created:livemode:)", expected: 0) {
                Benchmark.consume(
                    Stripe.Billing.Meter.Event(identifier: "mev_1", name: "calls", payload: Self.meterPayload, timestamp: 1, created: 1, livemode: false)
                )
            }
        }

        @Test
        func `Stripe.Billing.Meter.Event.id reads the identifier`() {
            Self.record("Stripe.Billing.Meter.Event.id", expected: 0) { Benchmark.consume(Self.meterEvent.id) }
        }

        @Test
        func `Stripe.Charge.init(id:refunded:disputed:) keeps the charge`() {
            Self.record("Stripe.Charge.init(id:refunded:disputed:)", expected: 0) { Benchmark.consume(Stripe.Charge(id: "ch_1", refunded: false, disputed: false)) }
        }

        @Test
        func `Stripe.Customer.init(id:email:name:) keeps the customer`() {
            Self.record("Stripe.Customer.init(id:email:name:)", expected: 0) { Benchmark.consume(Stripe.Customer(id: "cus_1", email: "a@example.com", name: "A")) }
        }

        @Test
        func `Stripe.Dispute.init(id:paymentIntent:) keeps the dispute`() {
            Self.record("Stripe.Dispute.init(id:paymentIntent:)", expected: 0) { Benchmark.consume(Stripe.Dispute(id: "dp_1", paymentIntent: .id("pi_1"))) }
        }

        @Test
        func `Stripe.Payment.Intent.init(id:latestCharge:) keeps the intent`() {
            Self.record("Stripe.Payment.Intent.init(id:latestCharge:)", expected: 0) { Benchmark.consume(Stripe.Payment.Intent(id: "pi_1", latestCharge: .id("ch_1"))) }
        }

        @Test
        func `Stripe.Payment.Link.init(id:) keeps the link`() {
            Self.record("Stripe.Payment.Link.init(id:)", expected: 0) { Benchmark.consume(Stripe.Payment.Link(id: "plink_1")) }
        }

        @Test
        func `Stripe.Price.init(id:) keeps the price`() {
            Self.record("Stripe.Price.init(id:)", expected: 0) { Benchmark.consume(Stripe.Price(id: "price_1")) }
        }

        @Test
        func `Stripe.Refund.init(id:status:paymentIntent:charge:) keeps the refund`() {
            Self.record("Stripe.Refund.init(id:status:paymentIntent:charge:)", expected: 0) {
                Benchmark.consume(Stripe.Refund(id: "re_1", paymentIntent: .id("pi_1"), charge: .id("ch_1")))
            }
        }

        @Test
        func `Stripe.Subscription.init(id:metadata:status:customer:) keeps the subscription`() {
            Self.record("Stripe.Subscription.init(id:metadata:status:customer:)", expected: 0) {
                Benchmark.consume(Stripe.Subscription(id: "sub_1", metadata: Self.subscriptionMetadata, customer: .id("cus_1")))
            }
        }
    }
#endif
