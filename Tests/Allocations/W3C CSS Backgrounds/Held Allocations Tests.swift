#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Backgrounds
    import W3C_CSS_Color
    import W3C_CSS_Images
    import W3C_CSS_Values
    import W3C_CSS_Variables

    private enum Sample {
        static let color: W3C.CSS.Color = W3C.CSS.Color.currentColor
        static let colors: [W3C.CSS.Color] = [Sample.color]
        static let side: W3C.CSS.Gradient.Direction.Side = W3C.CSS.Gradient.Direction.Side.top
        static let double: Swift.Double = 1.5
        static let angle: W3C.CSS.Angle = W3C.CSS.Angle.deg(Sample.double)
        static let lengthPercentage: W3C.CSS.LengthPercentage = W3C.CSS.LengthPercentage.auto
        static let lengthPercentages: [W3C.CSS.LengthPercentage] = [Sample.lengthPercentage]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.BackgroundImage allocates what its result holds`() {
            Self.record("W3C.CSS.BackgroundImage.linearGradient(stops:)", expected: 1) { Benchmark.consume(W3C.CSS.BackgroundImage.linearGradient(stops: Sample.colors)) }
            Self.record("W3C.CSS.BackgroundImage.linearGradient(to:stops:)", expected: 1) { Benchmark.consume(W3C.CSS.BackgroundImage.linearGradient(to: Sample.side, stops: Sample.colors)) }
            Self.record("W3C.CSS.BackgroundImage.radialGradient(stops:)", expected: 1) { Benchmark.consume(W3C.CSS.BackgroundImage.radialGradient(stops: Sample.colors)) }
            Self.record("W3C.CSS.BackgroundImage.conicGradient(from:stops:)", expected: 1) { Benchmark.consume(W3C.CSS.BackgroundImage.conicGradient(from: Sample.angle, stops: Sample.colors)) }
        }

        @Test
        func `W3C.CSS.BorderRadius.Values allocates what its result holds`() {
            Self.record("W3C.CSS.BorderRadius.Values.init(horizontal: [W3C.CSS.LengthPercentage], vertical: [W3C.CSS.LengthPercentage]?)", expected: 1) {
                Benchmark.consume(W3C.CSS.BorderRadius.Values(horizontal: Sample.lengthPercentages))
            }
            Self.record("W3C.CSS.BorderRadius.Values.init(_:)", expected: 1) { Benchmark.consume(W3C.CSS.BorderRadius.Values(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.BorderRadius.Values.init(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.BorderRadius.Values(Sample.lengthPercentage, Sample.lengthPercentage)) }
            Self.record("W3C.CSS.BorderRadius.Values.init(_:_:_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.BorderRadius.Values(Sample.lengthPercentage, Sample.lengthPercentage, Sample.lengthPercentage))
            }
            Self.record("W3C.CSS.BorderRadius.Values.init(_:_:_:_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.BorderRadius.Values(Sample.lengthPercentage, Sample.lengthPercentage, Sample.lengthPercentage, Sample.lengthPercentage))
            }
            Self.record("W3C.CSS.BorderRadius.Values.init(horizontal: W3C.CSS.LengthPercentage, vertical: W3C.CSS.LengthPercentage)", expected: 2) {
                Benchmark.consume(W3C.CSS.BorderRadius.Values(horizontal: Sample.lengthPercentage, vertical: Sample.lengthPercentage))
            }
        }

        @Test
        func `W3C.CSS.BorderRadius allocates what its result holds`() {
            Self.record("W3C.CSS.BorderRadius.init(radius:)", expected: 1) { Benchmark.consume(W3C.CSS.BorderRadius(radius: Sample.lengthPercentage)) }
            Self.record("W3C.CSS.BorderRadius.init(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.BorderRadius(Sample.lengthPercentages)) }
            Self.record("W3C.CSS.BorderRadius.lengthPercentage(_:)", expected: 1) { Benchmark.consume(W3C.CSS.BorderRadius.lengthPercentage(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.BorderRadius.elliptical(_:_:)", expected: 2) { Benchmark.consume(W3C.CSS.BorderRadius.elliptical(Sample.lengthPercentage, Sample.lengthPercentage)) }
            Self.record("W3C.CSS.BorderRadius.uniform(_:)", expected: 1) { Benchmark.consume(W3C.CSS.BorderRadius.uniform(Sample.lengthPercentage)) }
        }
    }
#endif
