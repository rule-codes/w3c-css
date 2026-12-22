#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Syntax

    private enum Sample {
        static let sheet = W3C.CSS.Import(url: "a.css")
        static let url: W3C.CSSOM.Url = "a.css"
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Import is counted by hand`() {
            Self.record("W3C.CSS.Import.description", expected: 2) { Benchmark.consume(Sample.sheet.description) }
            Self.record("W3C.CSS.Import.init(url:)", expected: 0) { Benchmark.consume(W3C.CSS.Import(url: Sample.url)) }
            Self.record("W3C.CSS.Import.layer(_:)", expected: 0) { Benchmark.consume(Sample.sheet.layer("a")) }
            Self.record("W3C.CSS.Import.prelude", expected: 1) { Benchmark.consume(Sample.sheet.prelude) }
            Self.record("W3C.CSS.Import.rule", expected: 1) { Benchmark.consume(Sample.sheet.rule) }
            Self.record("W3C.CSS.Import.url(_:)", expected: 0) { Benchmark.consume(W3C.CSS.Import.url(Sample.url)) }
        }

        @Test
        func `W3C.CSS.Namespace is counted by hand`() {
            Self.record("W3C.CSS.Namespace.`default`(_: W3C.CSSOM.Url)", expected: 0) { Benchmark.consume(W3C.CSS.Namespace.default(Sample.url)) }
            Self.record("W3C.CSS.Namespace.init(prefix:uri:)", expected: 0) { Benchmark.consume(W3C.CSS.Namespace(prefix: "a", uri: Sample.url)) }
            Self.record("W3C.CSS.Namespace.prefixed(_: String, _: W3C.CSSOM.Url)", expected: 0) { Benchmark.consume(W3C.CSS.Namespace.prefixed("a", Sample.url)) }
        }

        @Test
        func `W3C.CSS.Rule.Property is counted by hand`() {
            Self.record("W3C.CSS.Rule.Property.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.Rule.Property("--a")) }
        }
    }
#endif
