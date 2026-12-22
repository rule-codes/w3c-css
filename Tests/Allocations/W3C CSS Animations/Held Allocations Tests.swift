#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Testing
    import W3C_CSS
    import W3C_CSSOM
    import W3C_CSS_Animations
    import W3C_CSS_Easing
    import W3C_CSS_Masking
    import W3C_CSS_Syntax
    import W3C_CSS_Values

    private enum Sample {
        static let lengthPercentage: W3C.CSS.LengthPercentage = W3C.CSS.LengthPercentage.auto
        static let lengthPercentage2: (W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage) = (Sample.lengthPercentage, Sample.lengthPercentage)
        static let lengthPercentages: [(W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage)] = [Sample.lengthPercentage2]
        static let strings: [String] = ["a", "b"]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.OffsetPath allocates what its result holds`() {
            Self.record("W3C.CSS.OffsetPath.polygon(fillRule:points:)", expected: 1) { Benchmark.consume(W3C.CSS.OffsetPath.polygon(points: Sample.lengthPercentages)) }
        }

        @Test
        func `W3C.CSS.TimelineScope allocates what its result holds`() {
            Self.record("W3C.CSS.TimelineScope.multiple(_:)", expected: 1) { Benchmark.consume(W3C.CSS.TimelineScope.multiple(Sample.strings)) }
        }
    }
#endif
