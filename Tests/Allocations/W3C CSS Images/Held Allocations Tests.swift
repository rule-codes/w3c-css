#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSS_Color
    import W3C_CSS_Images
    import W3C_CSS_Values
    import W3C_CSS_Variables

    private enum Sample {
        static let double: Swift.Double = 1.5
        static let angle: W3C.CSS.Angle = W3C.CSS.Angle.deg(Sample.double)
        static let direction: W3C.CSS.Gradient.Direction = W3C.CSS.Gradient.Direction.angle(Sample.angle)
        static let direction2: W3C.CSS.Gradient.Direction? = Sample.direction
        static let color: W3C.CSS.Color = W3C.CSS.Color.currentColor
        static let colorStop: W3C.CSS.Gradient.ColorStop = W3C.CSS.Gradient.ColorStop(Sample.color)
        static let colorStops: [W3C.CSS.Gradient.ColorStop] = [Sample.colorStop]
        static let gradient: W3C.CSS.Gradient = W3C.CSS.Gradient.linear(direction: Sample.direction2, colorStops: Sample.colorStops)
        static let side: W3C.CSS.Gradient.Direction.Side = W3C.CSS.Gradient.Direction.Side.top
        static let colors: [W3C.CSS.Color] = [Sample.color]
        static let shape: W3C.CSS.Gradient.RadialOptions.Shape = W3C.CSS.Gradient.RadialOptions.Shape.circle
        static let paintLayer: W3C.CSS.PaintOrder.PaintLayer = W3C.CSS.PaintOrder.PaintLayer.fill
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Gradient allocates what its result holds`() {
            Self.record("W3C.CSS.Gradient.description", expected: 2) { Benchmark.consume(Sample.gradient.description) }
            Self.record("W3C.CSS.Gradient.linearGradient(to:colors:)", expected: 1) { Benchmark.consume(W3C.CSS.Gradient.linearGradient(to: Sample.side, colors: Sample.colors)) }
            Self.record("W3C.CSS.Gradient.linearGradient(angle:colors:)", expected: 1) { Benchmark.consume(W3C.CSS.Gradient.linearGradient(angle: Sample.angle, colors: Sample.colors)) }
            Self.record("W3C.CSS.Gradient.radialGradient(colors:)", expected: 1) { Benchmark.consume(W3C.CSS.Gradient.radialGradient(colors: Sample.colors)) }
            Self.record("W3C.CSS.Gradient.radialGradient(shape:size:at:colors:)", expected: 1) { Benchmark.consume(W3C.CSS.Gradient.radialGradient(shape: Sample.shape, colors: Sample.colors)) }
            Self.record("W3C.CSS.Gradient.conicGradient(colors:)", expected: 1) { Benchmark.consume(W3C.CSS.Gradient.conicGradient(colors: Sample.colors)) }
        }

        @Test
        func `W3C.CSS.Image allocates what its result holds`() {
            Self.record("W3C.CSS.Image.linearGradient(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Image.linearGradient(Sample.colors)) }
            Self.record("W3C.CSS.Image.linearGradient(angle:stops:)", expected: 1) { Benchmark.consume(W3C.CSS.Image.linearGradient(angle: Sample.angle, stops: Sample.colors)) }
            Self.record("W3C.CSS.Image.linearGradient(to:stops:)", expected: 1) { Benchmark.consume(W3C.CSS.Image.linearGradient(to: Sample.side, stops: Sample.colors)) }
            Self.record("W3C.CSS.Image.radialGradient(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Image.radialGradient(Sample.colors)) }
            Self.record("W3C.CSS.Image.conicGradient(from:stops:)", expected: 1) { Benchmark.consume(W3C.CSS.Image.conicGradient(from: Sample.angle, stops: Sample.colors)) }
        }

        @Test
        func `W3C.CSS.PaintOrder allocates what its result holds`() {
            Self.record("W3C.CSS.PaintOrder.first(_:)", expected: 1) { Benchmark.consume(W3C.CSS.PaintOrder.first(Sample.paintLayer)) }
        }
    }
#endif
