#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Positioning
    import W3C_CSS_Values

    private enum Sample {
        static let value = W3C.CSS.Inset.Value.auto
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Inset is counted by hand`() {
            Self.record("W3C.CSS.Inset.init(top: Value, right: Value, bottom: Value, left: Value)", expected: 0) {
                Benchmark.consume(W3C.CSS.Inset(top: Sample.value, right: Sample.value, bottom: Sample.value, left: Sample.value))
            }
        }

        @Test
        func `W3C.CSS.InsetInlineEnd is counted by hand`() {
            Self.record("W3C.CSS.InsetInlineEnd.init(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.InsetInlineEnd(Int(1))) }
        }

        @Test
        func `W3C.CSS.InsetInlineStart is counted by hand`() {
            Self.record("W3C.CSS.InsetInlineStart.init(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.InsetInlineStart(Int(1))) }
        }

        @Test
        func `W3C.CSS.PositionTry is counted by hand`() {
            Self.record("W3C.CSS.PositionTry.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.PositionTry("--a")) }
        }
    }
#endif
