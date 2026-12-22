#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Easing
    import W3C_CSS_Transitions
    import W3C_CSS_Values

    private enum Sample {
        static let time = W3C.CSS.Time.s(1)
        static let easing = W3C.CSS.EasingFunction.linear
    }

    extension Allocations {
        @Test
        func `W3C.CSS.TransitionDelay is counted by hand`() {
            Self.record("W3C.CSS.TransitionDelay.init(_: Time)", expected: 0) { Benchmark.consume(W3C.CSS.TransitionDelay(Sample.time)) }
        }

        @Test
        func `W3C.CSS.TransitionDuration is counted by hand`() {
            Self.record("W3C.CSS.TransitionDuration.init(_: Time)", expected: 0) { Benchmark.consume(W3C.CSS.TransitionDuration(Sample.time)) }
        }

        @Test
        func `W3C.CSS.TransitionTimingFunction is counted by hand`() {
            Self.record("W3C.CSS.TransitionTimingFunction.init(_: EasingFunction)", expected: 1) { Benchmark.consume(W3C.CSS.TransitionTimingFunction(Sample.easing)) }
        }
    }
#endif
