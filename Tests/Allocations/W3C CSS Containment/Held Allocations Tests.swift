#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Containment
    import W3C_CSS_Lists
    import W3C_CSS_Syntax
    import W3C_CSS_Values

    private enum Sample {
        static let sizeFeature: W3C.CSS.Container.SizeFeature = W3C.CSS.Container.SizeFeature.width
        static let lengthPercentage: W3C.CSS.LengthPercentage = W3C.CSS.LengthPercentage.auto
        static let sizeComparison: W3C.CSS.Container.SizeComparison = W3C.CSS.Container.SizeComparison.equalTo(Sample.lengthPercentage)
        static let condition: W3C.CSS.Container.Condition = W3C.CSS.Container.Condition.size(Sample.sizeFeature, Sample.sizeComparison)
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Container allocates what its result holds`() {
            Self.record("W3C.CSS.Container.not(name:_:)", expected: 1) { Benchmark.consume(W3C.CSS.Container.not(Sample.condition)) }
        }
    }
#endif
