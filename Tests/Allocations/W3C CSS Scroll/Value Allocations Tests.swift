#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Scroll
    import W3C_CSS_Values

    extension Allocations {
        @Test
        func `W3C.CSS.ScrollSnapType is counted by hand`() {
            Self.record("W3C.CSS.ScrollSnapType.axis(_:strictness:)", expected: 0) { Benchmark.consume(W3C.CSS.ScrollSnapType.axis(.x, strictness: .mandatory)) }
        }

        @Test
        func `W3C.CSS.ScrollbarColor is counted by hand`() {
            Self.record("W3C.CSS.ScrollbarColor.rgb(thumbR:thumbG:thumbB:trackR:trackG:trackB:)", expected: 0) {
                Benchmark.consume(W3C.CSS.ScrollbarColor.rgb(thumbR: 1, thumbG: 2, thumbB: 3, trackR: 4, trackG: 5, trackB: 6))
            }
        }
    }
#endif
