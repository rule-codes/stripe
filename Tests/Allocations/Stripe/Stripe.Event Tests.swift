#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Stripe
    import Testing

    extension Allocations {
        static let chargeEventBody: [UInt8] = Array(
            #"{"id":"evt_2","type":"charge.refunded","created":1,"livemode":false,"data":{"object":{"id":"ch_1","refunded":true,"disputed":false}}}"#.utf8
        )
        static let chargeEvent: Stripe.Event? = {
            do throws(Stripe.Webhook.Failure) { return try Stripe.Event(chargeEventBody) } catch { return nil }
        }()
        static let emptyJSON: JSON = .object([])
        static let emptyObject = Stripe.Event.Object(emptyJSON)
        static let emptyObjectText: [Byte] = Array("{}".utf8).map(Byte.init(bitPattern:))

        @Test
        func `Stripe.Event.object(_:) reads the object as a charge`() {
            // CEILING: json's JSON.Coded.deserialize(_:) writes the value back to text and copies it to bytes before it parses the charge.
            Self.record("Stripe.Event.object(_:)", expected: 4) {
                do throws(JSON.Error) { Benchmark.consume(try Self.chargeEvent?.object(Stripe.Charge.self)) } catch {}
            }
        }

        @Test
        func `Stripe.Event.Object.init(_:) keeps the value`() {
            Self.record("Stripe.Event.Object.init(_:)", expected: 0) { Benchmark.consume(Stripe.Event.Object(Self.emptyJSON)) }
        }

        @Test
        func `Stripe.Event.Data.init(object:) keeps the object`() {
            Self.record("Stripe.Event.Data.init(object:)", expected: 0) { Benchmark.consume(Stripe.Event.Data(object: Self.emptyObject)) }
        }

        @Test
        func `Stripe.Event.Object.Coder.parse(_:) reads the value`() {
            Self.record("Stripe.Event.Object.Coder.parse(_:)", expected: 0) {
                do throws(JSON.Error) { Benchmark.consume(try Stripe.Event.Object.coder.parse(Self.emptyObjectText.span)) } catch {}
            }
        }

        @Test
        func `Stripe.Event.Object.Coder.serialize(_:into:) writes the value`() {
            // CEILING: the text is written into a new buffer.
            Self.record("Stripe.Event.Object.Coder.serialize(_:into:)", expected: 1) {
                var buffer: [UInt8] = []
                do throws(JSON.Error) { try Stripe.Event.Object.coder.serialize(Self.emptyObject, into: &buffer) } catch {}
                Benchmark.consume(buffer)
            }
        }
    }
#endif
