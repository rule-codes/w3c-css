#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing
    import W3C_CSS
    import W3C_CSS_Values

    extension Allocations {
        @Test
        func `W3C.CSS.Time writes into its caller's buffer`() {
            let value = W3C.CSS.Time.ms(150)
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("W3C.CSS.Time.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                W3C.CSS.Time.serialize(value, into: &buffer)
                Benchmark.consume(buffer)
            }
        }
    }
#endif
