#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Backgrounds
    import W3C_CSS_Images
    import W3C_CSS_Values
    import W3C_Compositing

    private enum Sample {
        static let url: W3C.CSSOM.Url = "a.png"
        static let positions: [W3C.CSS.Position] = [.keyword(.center)]
        static let modes: [W3C.Compositing.BlendMode] = [.normal]
        static let shadow = W3C.CSS.BoxShadow.Shadow(offsetX: .px(1), offsetY: .px(1))
        static let width = W3C.CSS.BorderWidth.Width.thin
        static let outset = W3C.CSS.BorderImage.Outset.Value.number(1)
        static let slice = W3C.CSS.BorderImage.Slice.Value.number(1)
        static let side = W3C.CSS.BorderImage.Width.Value.number(1)
        static let widths = W3C.CSS.BorderWidth.Values(.thin)
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Background is counted by hand`() {
            Self.record("W3C.CSS.Background.image(_:position:size:repeat:)", expected: 0) { Benchmark.consume(W3C.CSS.Background.image(Sample.url)) }
        }

        @Test
        func `W3C.CSS.BackgroundBlendMode is counted by hand`() {
            Self.record("W3C.CSS.BackgroundBlendMode.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.BackgroundBlendMode(.normal)) }
            Self.record("W3C.CSS.BackgroundBlendMode.values(_: W3C.Compositing.BlendMode)", expected: 0) { Benchmark.consume(W3C.CSS.BackgroundBlendMode.values(.normal)) }
            Self.record("W3C.CSS.BackgroundBlendMode.values(_: [W3C.Compositing.BlendMode])", expected: 0) { Benchmark.consume(W3C.CSS.BackgroundBlendMode.values(Sample.modes)) }
        }

        @Test
        func `W3C.CSS.BackgroundImage is counted by hand`() {
            Self.record("W3C.CSS.BackgroundImage.url(_:)", expected: 0) { Benchmark.consume(W3C.CSS.BackgroundImage.url(Sample.url)) }
        }

        @Test
        func `W3C.CSS.BackgroundPosition is counted by hand`() {
            Self.record("W3C.CSS.BackgroundPosition.init(_: Position)", expected: 0) { Benchmark.consume(W3C.CSS.BackgroundPosition(Sample.positions[0])) }
            Self.record("W3C.CSS.BackgroundPosition.init(_: [Position])", expected: 0) { Benchmark.consume(W3C.CSS.BackgroundPosition(Sample.positions)) }
        }

        @Test
        func `W3C.CSS.BackgroundRepeat is counted by hand`() {
            Self.record("W3C.CSS.BackgroundRepeat.init(_: RepeatStyle)", expected: 0) { Benchmark.consume(W3C.CSS.BackgroundRepeat(.noRepeat)) }
            Self.record("W3C.CSS.BackgroundRepeat.init(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.BackgroundRepeat(.repeat, .noRepeat)) }
        }

        @Test
        func `W3C.CSS.BorderImage.Outset is counted by hand`() {
            Self.record("W3C.CSS.BorderImage.Outset.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImage.Outset(Sample.outset)) }
            Self.record("W3C.CSS.BorderImage.Outset.init(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImage.Outset(Sample.outset, Sample.outset, Sample.outset, Sample.outset)) }
        }

        @Test
        func `W3C.CSS.BorderImage.Repeat is counted by hand`() {
            Self.record("W3C.CSS.BorderImage.Repeat.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImage.Repeat(.round)) }
            Self.record("W3C.CSS.BorderImage.Repeat.init(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImage.Repeat(.round, .stretch)) }
        }

        @Test
        func `W3C.CSS.BorderImage.Slice is counted by hand`() {
            Self.record("W3C.CSS.BorderImage.Slice.init(_:_:_:_:fill:)", expected: 0) {
                Benchmark.consume(W3C.CSS.BorderImage.Slice(Sample.slice, Sample.slice, Sample.slice, Sample.slice, fill: true))
            }
            Self.record("W3C.CSS.BorderImage.Slice.init(_:fill:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImage.Slice(Sample.slice, fill: true)) }
        }

        @Test
        func `W3C.CSS.BorderImage.Width is counted by hand`() {
            Self.record("W3C.CSS.BorderImage.Width.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImage.Width(Sample.side)) }
            Self.record("W3C.CSS.BorderImage.Width.init(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImage.Width(Sample.side, Sample.side, Sample.side, Sample.side)) }
            Self.record("W3C.CSS.BorderImage.Width.length(_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImage.Width.length(.px(1))) }
        }

        @Test
        func `W3C.CSS.BorderImageRepeat is counted by hand`() {
            Self.record("W3C.CSS.BorderImageRepeat.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImageRepeat(.round)) }
            Self.record("W3C.CSS.BorderImageRepeat.init(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderImageRepeat(.round, .stretch)) }
        }

        @Test
        func `W3C.CSS.BorderWidth.Values is counted by hand`() {
            Self.record("W3C.CSS.BorderWidth.Values.description", expected: 0) { Benchmark.consume(Sample.widths.description) }
            Self.record("W3C.CSS.BorderWidth.Values.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderWidth.Values(Sample.width)) }
            Self.record("W3C.CSS.BorderWidth.Values.init(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderWidth.Values(Sample.width, Sample.width, Sample.width, Sample.width)) }
            Self.record("W3C.CSS.BorderWidth.Values.init(top:horizontal:bottom:)", expected: 0) {
                Benchmark.consume(W3C.CSS.BorderWidth.Values(top: Sample.width, horizontal: Sample.width, bottom: Sample.width))
            }
            Self.record("W3C.CSS.BorderWidth.Values.init(vertical:horizontal:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderWidth.Values(vertical: Sample.width, horizontal: Sample.width)) }
        }

        @Test
        func `W3C.CSS.BorderWidth is counted by hand`() {
            Self.record("W3C.CSS.BorderWidth.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderWidth(Sample.width)) }
            Self.record("W3C.CSS.BorderWidth.init(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderWidth(Sample.width, Sample.width, Sample.width, Sample.width)) }
            Self.record("W3C.CSS.BorderWidth.init(top:horizontal:bottom:)", expected: 0) {
                Benchmark.consume(W3C.CSS.BorderWidth(top: Sample.width, horizontal: Sample.width, bottom: Sample.width))
            }
            Self.record("W3C.CSS.BorderWidth.init(vertical:horizontal:)", expected: 0) { Benchmark.consume(W3C.CSS.BorderWidth(vertical: Sample.width, horizontal: Sample.width)) }
        }

        @Test
        func `W3C.CSS.BoxShadow is counted by hand`() {
            Self.record("W3C.CSS.BoxShadow.init(_: Shadow)", expected: 0) { Benchmark.consume(W3C.CSS.BoxShadow(Sample.shadow)) }
        }
    }
#endif
