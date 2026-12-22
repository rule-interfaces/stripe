#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import JSON
    import Stripe
    import Testing

    extension Allocations {
        @Test
        func `Stripe.Mode.Flag.serialize(_:into:) writes the mode`() {
            // CEILING: the text is written into a new buffer.
            Self.record("Stripe.Mode.Flag.serialize(_:into:)", expected: 1) {
                var buffer: [UInt8] = []
                do throws(JSON.Error) { try Stripe.Mode.coder.serialize(.live, into: &buffer) } catch {}
                Benchmark.consume(buffer)
            }
        }
    }
#endif
