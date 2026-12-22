#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Images
    import W3C_CSS_Masking
    import W3C_CSS_Positioning
    import W3C_CSS_Values

    private enum Sample {
        static let color: W3C.CSS.Color = W3C.CSS.Color.currentColor
        static let colors: [W3C.CSS.Color] = [Sample.color]
        static let side: W3C.CSS.Gradient.Direction.Side = W3C.CSS.Gradient.Direction.Side.top
        static let double: Swift.Double = 1.5
        static let angle: W3C.CSS.Angle = W3C.CSS.Angle.deg(Sample.double)
        static let doubleDouble: (Swift.Double, Swift.Double) = (Sample.double, Sample.double)
        static let doubleDoubles: [(Swift.Double, Swift.Double)] = [Sample.doubleDouble]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.MaskImage allocates what its result holds`() {
            Self.record("W3C.CSS.MaskImage.linearGradient(_:)", expected: 1) { Benchmark.consume(W3C.CSS.MaskImage.linearGradient(Sample.colors)) }
            Self.record("W3C.CSS.MaskImage.linearGradient(to:stops:)", expected: 1) { Benchmark.consume(W3C.CSS.MaskImage.linearGradient(to: Sample.side, stops: Sample.colors)) }
            Self.record("W3C.CSS.MaskImage.radialGradient(_:)", expected: 1) { Benchmark.consume(W3C.CSS.MaskImage.radialGradient(Sample.colors)) }
            Self.record("W3C.CSS.MaskImage.conicGradient(from:stops:)", expected: 1) { Benchmark.consume(W3C.CSS.MaskImage.conicGradient(from: Sample.angle, stops: Sample.colors)) }
        }

        @Test
        func `W3C.CSS.ShapeOutside allocates what its result holds`() {
            Self.record("W3C.CSS.ShapeOutside.polygon(_:box:)", expected: 1) { Benchmark.consume(W3C.CSS.ShapeOutside.polygon(Sample.doubleDoubles)) }
        }
    }
#endif
