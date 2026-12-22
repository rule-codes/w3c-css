#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Color
    import W3C_CSS_Text_Decoration
    import W3C_CSS_Values

    private enum Sample {
        static let textDecorationLineValue: W3C.CSS.TextDecorationLineValue = W3C.CSS.TextDecorationLineValue.none
        static let textDecorationLine: W3C.CSS.TextDecorationLine = W3C.CSS.TextDecorationLine.value(Sample.textDecorationLineValue)
    }

    extension Allocations {
        @Test
        func `W3C.CSS.TextDecorationValue allocates what its result holds`() {
            Self.record("W3C.CSS.TextDecorationValue.init(_: TextDecorationLine, style: TextDecorationStyle?, color: Color?, thickness: LengthPercentage?)", expected: 1) {
                Benchmark.consume(W3C.CSS.TextDecorationValue(Sample.textDecorationLine))
            }
        }
    }
#endif
