#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Grid
    import W3C_CSS_Values

    private enum Sample {
        static let names: [String]? = ["a"]
        static let size: W3C.CSS.GridTrackSize? = .auto
    }

    extension Allocations {
        @Test
        func `W3C.CSS.GridAreaCoordinates is counted by hand`() {
            Self.record("W3C.CSS.GridAreaCoordinates.init(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.GridAreaCoordinates(1, 2)) }
            Self.record("W3C.CSS.GridAreaCoordinates.init(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.GridAreaCoordinates(1, 2, 3, 4)) }
        }

        @Test
        func `W3C.CSS.GridLine is counted by hand`() {
            Self.record("W3C.CSS.GridLine.end(_:)", expected: 0) { Benchmark.consume(W3C.CSS.GridLine.end(1)) }
            Self.record("W3C.CSS.GridLine.init(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.GridLine(1)) }
        }

        @Test
        func `W3C.CSS.GridTemplate.AreaRow is counted by hand`() {
            Self.record("W3C.CSS.GridTemplate.AreaRow.init(_:lineNamesBefore:lineNamesAfter:size:)", expected: 0) {
                Benchmark.consume(W3C.CSS.GridTemplate.AreaRow("a", lineNamesBefore: Sample.names, lineNamesAfter: Sample.names, size: Sample.size))
            }
        }
    }
#endif
