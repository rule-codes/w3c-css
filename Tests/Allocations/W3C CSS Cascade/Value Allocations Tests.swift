#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Cascade
    import W3C_CSS_Syntax

    private enum Sample {
        static let sheet = W3C.CSS.Import(url: "a.css")
        static let supports = W3C.CSS.Supports.fontTech(.variations)
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Import is counted by hand`() {
            Self.record("W3C.CSS.Import.supports(_:)", expected: 1) { Benchmark.consume(Sample.sheet.supports(Sample.supports)) }
        }
    }
#endif
