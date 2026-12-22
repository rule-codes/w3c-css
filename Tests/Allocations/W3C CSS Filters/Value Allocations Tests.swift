#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Filters
    import W3C_CSS_Values

    private enum Sample {
        static let filters: [W3C.CSS.FilterFunction] = [.blur(.px(1))]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.BackdropFilter is counted by hand`() {
            Self.record("W3C.CSS.BackdropFilter.urlWithFilters(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.BackdropFilter.urlWithFilters("a.svg", Sample.filters)) }
        }
    }
#endif
