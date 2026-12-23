#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_UI
    import W3C_CSS_Values

    private enum Sample {
        static let color = W3C.CSS.Color.named(.black)
    }

    extension Allocations {
        @Test
        func `W3C.CSS.WebkitTapHighlightColor allocates what its result holds`() {
            Self.record("W3C.CSS.WebkitTapHighlightColor.alpha(_:opacity:)", expected: 1) {
                Benchmark.consume(W3C.CSS.WebkitTapHighlightColor.alpha(Sample.color, opacity: 0.5))
            }
        }
    }
#endif
