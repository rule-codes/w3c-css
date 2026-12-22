#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Containment

    private enum Sample {
        static let container = W3C.CSS.Container(nil, .orientation(.portrait))
        static let condition = W3C.CSS.Container.Condition.orientation(.portrait)
    }

    extension Allocations {
        @Test(.timeLimit(.minutes(1)))
        func `W3C.CSS.Container is counted by hand`() {
            Self.record("W3C.CSS.Container.&&(_:_:)", expected: 1) { Benchmark.consume(Sample.container && Sample.container) }
            Self.record("W3C.CSS.Container.and(_:)", expected: 1) { Benchmark.consume(Sample.container.and(Sample.condition)) }
            Self.record("W3C.CSS.Container.description", expected: 1) { Benchmark.consume(Sample.container.description) }
            Self.record("W3C.CSS.Container.init(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.Container(nil, Sample.condition)) }
            Self.record("W3C.CSS.Container.or(_:)", expected: 1) { Benchmark.consume(Sample.container.or(Sample.condition)) }
            Self.record("W3C.CSS.Container.prelude", expected: 1) { Benchmark.consume(Sample.container.prelude) }
            Self.record("W3C.CSS.Container.||(_:_:)", expected: 1) { Benchmark.consume(Sample.container || Sample.container) }
        }
    }
#endif
