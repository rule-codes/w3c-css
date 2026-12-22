#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Images
    import W3C_CSS_Lists
    import W3C_CSS_Values

    private enum Sample {
        static let color: W3C.CSS.Color = W3C.CSS.Color.currentColor
        static let colors: [W3C.CSS.Color] = [Sample.color]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.ListStyleImage allocates what its result holds`() {
            Self.record("W3C.CSS.ListStyleImage.linearGradient(_:)", expected: 1) { Benchmark.consume(W3C.CSS.ListStyleImage.linearGradient(Sample.colors)) }
        }
    }
#endif
