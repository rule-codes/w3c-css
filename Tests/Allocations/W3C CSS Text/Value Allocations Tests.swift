#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Text
    import W3C_CSS_Values

    private enum Sample {
        static let shadow = W3C.CSS.TextShadowValue(offsetX: .px(1), offsetY: .px(1))
    }

    extension Allocations {
        @Test
        func `W3C.CSS.TextEmphasis is counted by hand`() {
            Self.record("W3C.CSS.TextEmphasis.init(string:color:)", expected: 0) { Benchmark.consume(W3C.CSS.TextEmphasis(string: "a")) }
        }

        @Test
        func `W3C.CSS.TextShadow is counted by hand`() {
            Self.record("W3C.CSS.TextShadow.init(_: TextShadowValue)", expected: 0) { Benchmark.consume(W3C.CSS.TextShadow(Sample.shadow)) }
        }
    }
#endif
