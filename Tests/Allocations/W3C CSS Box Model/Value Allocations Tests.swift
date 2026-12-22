#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Box_Model
    import W3C_CSS_Values

    private enum Sample {
        static let side: W3C.CSS.LengthPercentage? = .px(1)
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Margin is counted by hand`() {
            Self.record("W3C.CSS.Margin.sides(vertical: W3C.CSS.LengthPercentage?, horizontal: W3C.CSS.LengthPercentage?)", expected: 0) {
                Benchmark.consume(W3C.CSS.Margin.sides(vertical: Optional(.px(1)), horizontal: Optional(.px(1))))
            }
        }

        @Test
        func `W3C.CSS.Padding.NamedSides is counted by hand`() {
            Self.record("W3C.CSS.Padding.NamedSides.init(vertical:horizontal:)", expected: 0) { Benchmark.consume(W3C.CSS.Padding.NamedSides(vertical: Sample.side, horizontal: Sample.side)) }
        }

        @Test
        func `W3C.CSS.Padding is counted by hand`() {
            Self.record("W3C.CSS.Padding.sides(vertical: W3C.CSS.LengthPercentage?, horizontal: W3C.CSS.LengthPercentage?)", expected: 0) {
                Benchmark.consume(W3C.CSS.Padding.sides(vertical: Sample.side, horizontal: Sample.side))
            }
        }
    }
#endif
