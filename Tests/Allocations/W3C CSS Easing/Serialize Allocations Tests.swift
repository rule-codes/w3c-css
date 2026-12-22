#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing
    import W3C_CSS
    import W3C_CSS_Easing

    extension Allocations {
        @Test
        func `W3C.CSS.EasingFunction writes into its caller's buffer`() {
            let value = W3C.CSS.EasingFunction.cubicBezier(0.4, 0, 0.2, 1)
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("W3C.CSS.EasingFunction.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                W3C.CSS.EasingFunction.serialize(value, into: &buffer)
                Benchmark.consume(buffer)
            }
        }
    }
#endif
