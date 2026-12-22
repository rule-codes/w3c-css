#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII
    import Benchmark
    import Formatter
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSS_Box_Model
    import W3C_CSS_Values
    import W3C_CSS_Variables

    private enum Sample {
        static let double: Swift.Double = 1.5
        static let size: W3C.CSS.Anchor.Size = W3C.CSS.Anchor.Size()
        static let lengthPercentage: W3C.CSS.LengthPercentage = W3C.CSS.LengthPercentage.auto
        static let lengthPercentage2: (W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage) = (Sample.lengthPercentage, Sample.lengthPercentage)
        static let lengthPercentages: [(W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage)] = [Sample.lengthPercentage2]
        static let length: W3C.CSS.Length = W3C.CSS.Length.auto
        static let environment: W3C.CSS.Environment = W3C.CSS.Environment.safeAreaInsetTop
        static let unit: W3C.CSS.Length.Unit = W3C.CSS.Length.Unit.px
        static let calculation: W3C.CSS.Calculation = W3C.CSS.Calculation.length(Sample.double, Sample.unit)
        static let string: String = "a"
        static let colorInterpolationMethod: W3C.CSS.ColorInterpolationMethod = W3C.CSS.ColorInterpolationMethod(colorSpace: Sample.string)
        static let color: W3C.CSS.Color = W3C.CSS.Color.currentColor
        static let number: W3C.CSS.Number = W3C.CSS.Number.zero
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Length allocates what its result holds`() {
            Self.record("W3C.CSS.Length.percent(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Length.percent(Sample.double)) }
        }

        @Test
        func `W3C.CSS.AnchorSizeConvertible allocates what its result holds`() {
            Self.record("W3C.CSS.AnchorSizeConvertible.anchorSize(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Height.anchorSize(Sample.size)) }
            Self.record("W3C.CSS.AnchorSizeConvertible.anchorSize(_:_:fallback:)", expected: 1) { Benchmark.consume(W3C.CSS.Height.anchorSize()) }
        }

        @Test
        func `W3C.CSS.BasicShape allocates what its result holds`() {
            Self.record("W3C.CSS.BasicShape.polygon(fillRule:points:)", expected: 1) { Benchmark.consume(W3C.CSS.BasicShape.polygon(points: Sample.lengthPercentages)) }
        }

        @Test
        func `W3C.CSS.Calculation allocates what its result holds`() {
            Self.record("W3C.CSS.Calculation.length(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Calculation.length(Sample.length)) }
            Self.record("W3C.CSS.Calculation.environment(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Calculation.environment(Sample.environment)) }
        }

        @Test
        func `W3C.CSS.CalculationConvertible allocates what its result holds`() {
            Self.record("W3C.CSS.CalculationConvertible.min(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.BasicShape.ShapeRadius.min(Sample.calculation, Sample.calculation)) }
            Self.record("W3C.CSS.CalculationConvertible.max(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.BasicShape.ShapeRadius.max(Sample.calculation, Sample.calculation)) }
            Self.record("W3C.CSS.CalculationConvertible.clamp(_:_:_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.BasicShape.ShapeRadius.clamp(Sample.calculation, Sample.calculation, Sample.calculation))
            }
            Self.record("W3C.CSS.CalculationConvertible.environment(_:or:)", expected: 1) { Benchmark.consume(W3C.CSS.BasicShape.ShapeRadius.environment(Sample.environment)) }
        }

        @Test
        func `W3C.CSS.Color allocates what its result holds`() {
            Self.record("W3C.CSS.Color.mix(_:_:_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.Color.mix(Sample.colorInterpolationMethod, Sample.color, Sample.color)) }
            Self.record("W3C.CSS.Color.lightDark(light:dark:)", expected: 1) { Benchmark.consume(W3C.CSS.Color.lightDark(light: Sample.color, dark: Sample.color)) }
        }

        @Test
        func `W3C.CSS.NumberConvertible allocates what its result holds`() {
            Self.record("W3C.CSS.NumberConvertible.init(_: W3C.CSS.Number)", expected: 1) { Benchmark.consume(W3C.CSS.Calculation(Sample.number)) }
            Self.record("W3C.CSS.NumberConvertible.init(_: Double)", expected: 1) { Benchmark.consume(W3C.CSS.Calculation(Sample.double)) }
            Self.record("W3C.CSS.NumberConvertible.one", expected: 1) { Benchmark.consume(W3C.CSS.Calculation.one) }
        }
    }
#endif
