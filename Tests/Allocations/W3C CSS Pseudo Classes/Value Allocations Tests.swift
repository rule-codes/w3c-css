#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Pseudo_Classes

    extension Allocations {
        @Test
        func `W3C.CSS.NthChild is counted by hand`() {
            Self.record("W3C.CSS.NthChild.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.NthChild(2)) }
        }

        @Test
        func `W3C.CSS.NthLastChild is counted by hand`() {
            Self.record("W3C.CSS.NthLastChild.init(_:)", expected: 1) { Benchmark.consume(W3C.CSS.NthLastChild(2)) }
        }

        @Test
        func `W3C.CSS.NthLastOfType is counted by hand`() {
            Self.record("W3C.CSS.NthLastOfType.init(_:)", expected: 1) { Benchmark.consume(W3C.CSS.NthLastOfType(2)) }
        }

        @Test
        func `W3C.CSS.NthOfType is counted by hand`() {
            Self.record("W3C.CSS.NthOfType.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.NthOfType(2)) }
        }
    }
#endif
