#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Stripe
    import Testing

    extension Allocations {
        static let body: [UInt8] = Array(#"{"id":"evt_1","type":"checkout.session.completed"}"#.utf8)
        static let secret = "whsec_test_secret_of_some_length"
        static let signature = Stripe.Webhook.Signature(of: body, stamp: "1800000000", secret: secret)
        static let header = signature.description

        @Test
        func `Stripe.Webhook.Signature.init(header:) splits the header into its stamp and codes`() {
            // CEILING: the signature keeps a list of its codes and the text of each code.
            Self.record("Stripe.Webhook.Signature.init(header:)", expected: 2) {
                do throws(Stripe.Webhook.Failure) { Benchmark.consume(try Stripe.Webhook.Signature(header: Self.header)) } catch {}
            }
        }

        @Test
        func `Stripe.Webhook.Signature.init(of:stamp:secret:) runs a keyed hash and keeps its code`() {
            // CEILING: the signed message, the key and the keyed hash of IETF RFC 2104 make bytes; the signature keeps the hexadecimal code in a list.
            Self.record("Stripe.Webhook.Signature.init(of:stamp:secret:)", expected: 16) {
                Benchmark.consume(Stripe.Webhook.Signature(of: Self.body, stamp: "1800000000", secret: Self.secret))
            }
        }

        @Test
        func `Stripe.Webhook.Signature.description writes the header`() {
            // CEILING: the header is one string, reserved once.
            Self.record("Stripe.Webhook.Signature.description", expected: 1) { Benchmark.consume(Self.signature.description) }
        }

        @Test
        func `Stripe.Webhook.Signature.verify(_:secret:at:tolerance:) signs the body`() {
            // CEILING: signing the body as above.
            Self.record("Stripe.Webhook.Signature.verify(_:secret:at:tolerance:)", expected: 16) {
                do throws(Stripe.Webhook.Failure) { try Self.signature.verify(Self.body, secret: Self.secret, at: 1_800_000_000) } catch {}
            }
        }
    }
#endif
