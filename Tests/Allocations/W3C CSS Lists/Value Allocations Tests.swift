#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Lists

    extension Allocations {
        @Test
        func `W3C.CSS.CounterIncrement.Counter is counted by hand`() {
            Self.record("W3C.CSS.CounterIncrement.Counter.init(name:value:)", expected: 0) { Benchmark.consume(W3C.CSS.CounterIncrement.Counter(name: "a", value: 1)) }
        }

        @Test
        func `W3C.CSS.CounterReset.Counter is counted by hand`() {
            Self.record("W3C.CSS.CounterReset.Counter.init(name:reversed:value:)", expected: 0) { Benchmark.consume(W3C.CSS.CounterReset.Counter(name: "a", value: 1)) }
        }

        @Test
        func `W3C.CSS.CounterSet.Counter is counted by hand`() {
            Self.record("W3C.CSS.CounterSet.Counter.init(name:value:)", expected: 0) { Benchmark.consume(W3C.CSS.CounterSet.Counter(name: "a", value: 1)) }
        }

        @Test
        func `W3C.CSS.ListStyle is counted by hand`() {
            Self.record("W3C.CSS.ListStyle.withImage(_:)", expected: 0) { Benchmark.consume(W3C.CSS.ListStyle.withImage("a.png")) }
        }

        @Test
        func `W3C.CSS.ListStyleImage is counted by hand`() {
            Self.record("W3C.CSS.ListStyleImage.url(_:)", expected: 0) { Benchmark.consume(W3C.CSS.ListStyleImage.url("a.png")) }
        }
    }
#endif
