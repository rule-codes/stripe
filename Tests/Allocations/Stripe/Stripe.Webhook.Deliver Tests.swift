#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe
    import Testing

    extension Allocations {
        static let delivery = Stripe.Webhook.Deliver.Input(String(decoding: body, as: UTF8.self), signature: signature)

        @Test
        func `Stripe.Webhook.Deliver.Input.event(secret:at:tolerance:) verifies and reads the event`() {
            // CEILING: the payload is copied to bytes, signed as Stripe.Webhook.Signature.verify signs it, and the event's text and object are read.
            Self.record("Stripe.Webhook.Deliver.Input.event(secret:at:tolerance:)", expected: 10) {
                do throws(Stripe.Webhook.Failure) { Benchmark.consume(try Self.delivery.event(secret: Self.secret, at: 1_800_000_000)) } catch {}
            }
        }
    }
#endif
