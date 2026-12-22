#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Media_Queries
    import W3C_CSS_Syntax

    private enum Sample {
        static let sheet = W3C.CSS.Import(url: "a.css")
        static let queries = [W3C.CSS.Media.print]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Import is counted by hand`() {
            Self.record("W3C.CSS.Import.media(_: W3C.CSS.Media)", expected: 0) { Benchmark.consume(Sample.sheet.media(Sample.queries[0])) }
            Self.record("W3C.CSS.Import.media(_: [W3C.CSS.Media])", expected: 1) { Benchmark.consume(Sample.sheet.media(Sample.queries)) }
        }

        @Test
        func `W3C.CSS.Media is counted by hand`() {
            Self.record("W3C.CSS.Media.aspectRatio(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.aspectRatio(16, 9)) }
            Self.record("W3C.CSS.Media.maxAspectRatio(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.maxAspectRatio(16, 9)) }
            Self.record("W3C.CSS.Media.minAspectRatio(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.minAspectRatio(16, 9)) }
        }
    }
#endif
