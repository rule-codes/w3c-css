#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Variables

    private enum Sample {
        static let name: W3C.CSSOM.DashedIdent = "--a"
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Variable is counted by hand`() {
            Self.record("W3C.CSS.Variable.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.Variable<Int>(Sample.name)) }
        }
    }
#endif
