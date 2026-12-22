#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Backgrounds
    import W3C_CSS_Multicolumn
    import W3C_CSS_Values

    private enum Sample {
        static let width = W3C.CSS.BorderWidth.Width.thin
    }

    extension Allocations {
        @Test
        func `W3C.CSS.ColumnRule is counted by hand`() {
            Self.record("W3C.CSS.ColumnRule.rule(_: W3C.CSS.LineStyle, _: W3C.CSS.BorderWidth.Width)", expected: 0) { Benchmark.consume(W3C.CSS.ColumnRule.rule(.solid, Sample.width)) }
        }
    }
#endif
