#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing
    import W3C_CSS
    import W3C_CSS_Easing
    import W3C_CSS_Transitions
    import W3C_CSS_Values

    extension Allocations {
        @Test
        func `W3C.CSS.Transition.Configuration writes into its caller's buffer`() {
            let value = W3C.CSS.Transition.Configuration(property: .all, duration: .ms(150), timingFunction: .ease)
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("W3C.CSS.Transition.Configuration.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                W3C.CSS.Transition.Configuration.serialize(value, into: &buffer)
                Benchmark.consume(buffer)
            }
        }

        @Test
        func `W3C.CSS.Transition writes into its caller's buffer`() {
            let value = W3C.CSS.Transition(duration: .ms(150))
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("W3C.CSS.Transition.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                W3C.CSS.Transition.serialize(value, into: &buffer)
                Benchmark.consume(buffer)
            }
        }

        @Test
        func `W3C.CSS.TransitionBehavior writes into its caller's buffer`() {
            let value = W3C.CSS.TransitionBehavior.allowDiscrete
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("W3C.CSS.TransitionBehavior.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                W3C.CSS.TransitionBehavior.serialize(value, into: &buffer)
                Benchmark.consume(buffer)
            }
        }

        @Test
        func `W3C.CSS.TransitionTimingFunction writes into its caller's buffer`() {
            let value = W3C.CSS.TransitionTimingFunction(.easeInOut)
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("W3C.CSS.TransitionTimingFunction.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                W3C.CSS.TransitionTimingFunction.serialize(value, into: &buffer)
                Benchmark.consume(buffer)
            }
        }
    }
#endif
