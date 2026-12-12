#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Stripe
    import Testing

    extension Allocations {
        static let expandedCharge = Stripe.Expandable<Stripe.Charge>.object(Stripe.Charge(id: "ch_1", refunded: false, disputed: false))
        static let expandableText: [Byte] = Array(#""ch_1""#.utf8).map(Byte.init(bitPattern:))

        @Test
        func `Stripe.Expandable.coder makes a coder`() {
            Self.record("Stripe.Expandable.coder", expected: 0) { Benchmark.consume(Stripe.Expandable<Stripe.Charge>.coder) }
        }

        @Test
        func `Stripe.Expandable.Coder.init() makes a coder`() {
            Self.record("Stripe.Expandable.Coder.init()", expected: 0) { Benchmark.consume(Stripe.Expandable<Stripe.Charge>.Coder()) }
        }

        @Test
        func `Stripe.Expandable.id reads the identifier`() {
            Self.record("Stripe.Expandable.id", expected: 0) { Benchmark.consume(Self.expandedCharge.id) }
        }

        @Test
        func `Stripe.Expandable.object reads the object`() {
            Self.record("Stripe.Expandable.object", expected: 0) { Benchmark.consume(Self.expandedCharge.object) }
        }

        @Test
        func `Stripe.Expandable.Coder.parse(_:) reads an identifier`() {
            Self.record("Stripe.Expandable.Coder.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try Stripe.Expandable<Stripe.Charge>.coder.parse(Self.expandableText.span))
                } catch {}
            }
        }

        @Test
        func `Stripe.Expandable.Coder.serialize(_:into:) writes the object`() {
            // CEILING: the buffer grows as the charge's text is written into it.
            Self.record("Stripe.Expandable.Coder.serialize(_:into:)", expected: 3) {
                var buffer: [UInt8] = []
                do throws(JSON.Error) { try Stripe.Expandable<Stripe.Charge>.coder.serialize(Self.expandedCharge, into: &buffer) } catch {}
                Benchmark.consume(buffer)
            }
        }
    }
#endif
