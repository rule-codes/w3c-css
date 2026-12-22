#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Values
    import W3C_CSS_Visual

    extension Allocations {
        @Test
        func `W3C.CSS.AspectRatio is counted by hand`() {
            Self.record("W3C.CSS.AspectRatio.ratio(_: some BinaryInteger, _: some BinaryInteger)", expected: 0) { Benchmark.consume(Result { try W3C.CSS.AspectRatio.ratio(Int(16), Int(9)) }) }
        }

        @Test
        func `W3C.CSS.ObjectPosition is counted by hand`() {
            Self.record("W3C.CSS.ObjectPosition.px(_:)", expected: 0) { Benchmark.consume(W3C.CSS.ObjectPosition.px(1)) }
        }
    }
#endif
