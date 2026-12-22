#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Masking
    import W3C_CSS_Values

    private enum Sample {
        static let point = W3C.CSS.Point(x: .px(1), y: .px(1))
        static let points = [W3C.CSS.Point(x: .px(1), y: .px(1))]
        static let polygon = W3C.CSS.PolygonShape(points: [W3C.CSS.Point(x: .px(1), y: .px(1))])
        static let outset = W3C.CSS.MaskBorder.Outset.Value.number(1)
        static let slice = W3C.CSS.MaskBorder.Slice.Value.number(1)
        static let side = W3C.CSS.MaskBorder.Width.Value.number(1)
        static let modes: [W3C.CSS.MaskMode.MaskingMode] = [.alpha]
        static let positions: [W3C.CSS.Position] = [.keyword(.center)]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.ClipPath is counted by hand`() {
            Self.record("W3C.CSS.ClipPath.circle(_:at:)", expected: 0) { Benchmark.consume(W3C.CSS.ClipPath.circle(.px(1), at: Sample.point)) }
            Self.record("W3C.CSS.ClipPath.ellipse(radiusX:radiusY:center:)", expected: 0) { Benchmark.consume(W3C.CSS.ClipPath.ellipse(radiusX: .px(1), radiusY: .px(1), center: Sample.point)) }
            Self.record("W3C.CSS.ClipPath.polygon(points:)", expected: 0) { Benchmark.consume(W3C.CSS.ClipPath.polygon(points: Sample.points)) }
        }

        @Test
        func `W3C.CSS.Mask is counted by hand`() {
            Self.record("W3C.CSS.Mask.url(_:)", expected: 0) { Benchmark.consume(W3C.CSS.Mask.url("a.svg")) }
        }

        @Test
        func `W3C.CSS.MaskBorder.Outset is counted by hand`() {
            Self.record("W3C.CSS.MaskBorder.Outset.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskBorder.Outset(Sample.outset)) }
            Self.record("W3C.CSS.MaskBorder.Outset.init(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskBorder.Outset(Sample.outset, Sample.outset, Sample.outset, Sample.outset)) }
        }

        @Test
        func `W3C.CSS.MaskBorder.Repeat is counted by hand`() {
            Self.record("W3C.CSS.MaskBorder.Repeat.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskBorder.Repeat(.round)) }
            Self.record("W3C.CSS.MaskBorder.Repeat.init(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskBorder.Repeat(.round, .stretch)) }
        }

        @Test
        func `W3C.CSS.MaskBorder.Slice is counted by hand`() {
            Self.record("W3C.CSS.MaskBorder.Slice.init(_:_:_:_:fill:)", expected: 0) {
                Benchmark.consume(W3C.CSS.MaskBorder.Slice(Sample.slice, Sample.slice, Sample.slice, Sample.slice, fill: true))
            }
            Self.record("W3C.CSS.MaskBorder.Slice.init(_:fill:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskBorder.Slice(Sample.slice, fill: true)) }
        }

        @Test
        func `W3C.CSS.MaskBorder.Width is counted by hand`() {
            Self.record("W3C.CSS.MaskBorder.Width.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskBorder.Width(Sample.side)) }
            Self.record("W3C.CSS.MaskBorder.Width.init(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskBorder.Width(Sample.side, Sample.side, Sample.side, Sample.side)) }
        }

        @Test
        func `W3C.CSS.MaskBorderRepeat is counted by hand`() {
            Self.record("W3C.CSS.MaskBorderRepeat.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskBorderRepeat(.round)) }
            Self.record("W3C.CSS.MaskBorderRepeat.init(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskBorderRepeat(.round, .stretch)) }
        }

        @Test
        func `W3C.CSS.MaskImage is counted by hand`() {
            Self.record("W3C.CSS.MaskImage.url(_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskImage.url("a.svg")) }
        }

        @Test
        func `W3C.CSS.MaskMode is counted by hand`() {
            Self.record("W3C.CSS.MaskMode.values(_: MaskingMode)", expected: 0) { Benchmark.consume(W3C.CSS.MaskMode.values(.alpha)) }
            Self.record("W3C.CSS.MaskMode.values(_: [MaskingMode])", expected: 0) { Benchmark.consume(W3C.CSS.MaskMode.values(Sample.modes)) }
        }

        @Test
        func `W3C.CSS.MaskPosition is counted by hand`() {
            Self.record("W3C.CSS.MaskPosition.init(_: Position)", expected: 0) { Benchmark.consume(W3C.CSS.MaskPosition(Sample.positions[0])) }
            Self.record("W3C.CSS.MaskPosition.init(_: [Position])", expected: 0) { Benchmark.consume(W3C.CSS.MaskPosition(Sample.positions)) }
        }

        @Test
        func `W3C.CSS.MaskRepeat is counted by hand`() {
            Self.record("W3C.CSS.MaskRepeat.init(_: RepeatStyle)", expected: 0) { Benchmark.consume(W3C.CSS.MaskRepeat(.repeatX)) }
            Self.record("W3C.CSS.MaskRepeat.init(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.MaskRepeat(.repeatX, .repeatY)) }
        }

        @Test
        func `W3C.CSS.PolygonShape is counted by hand`() {
            Self.record("W3C.CSS.PolygonShape.description", expected: 1) { Benchmark.consume(Sample.polygon.description) }
            Self.record("W3C.CSS.PolygonShape.init(points:)", expected: 0) { Benchmark.consume(W3C.CSS.PolygonShape(points: Sample.points)) }
        }
    }
#endif
