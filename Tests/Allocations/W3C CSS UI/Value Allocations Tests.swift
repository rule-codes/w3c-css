#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_UI
    import W3C_CSS_Values

    private enum Sample {
        static let highlight = W3C.CSS.WebkitTapHighlightColor.color(.named(.black))
        static let fill = W3C.CSS.WebkitTextFillColor.color(.named(.black))
        static let stroke = W3C.CSS.WebkitTextStroke.StrokeColor.color(.named(.black))
        static let strokeColor = W3C.CSS.WebkitTextStrokeColor.color(.named(.black))
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Outline is counted by hand`() {
            Self.record("W3C.CSS.Outline.outline(_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.Outline.outline(.thin, .dotted, .auto)) }
        }

        @Test
        func `W3C.CSS.WebkitTapHighlightColor is counted by hand`() {
            Self.record("W3C.CSS.WebkitTapHighlightColor.description", expected: 0) { Benchmark.consume(Sample.highlight.description) }
        }

        @Test
        func `W3C.CSS.WebkitTextFillColor is counted by hand`() {
            Self.record("W3C.CSS.WebkitTextFillColor.description", expected: 0) { Benchmark.consume(Sample.fill.description) }
        }

        @Test
        func `W3C.CSS.WebkitTextStroke.StrokeColor is counted by hand`() {
            Self.record("W3C.CSS.WebkitTextStroke.StrokeColor.description", expected: 0) { Benchmark.consume(Sample.stroke.description) }
        }

        @Test
        func `W3C.CSS.WebkitTextStroke is counted by hand`() {
            Self.record("W3C.CSS.WebkitTextStroke.stroke(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.WebkitTextStroke.stroke(.thin, .color(.named(.black)))) }
        }

        @Test
        func `W3C.CSS.WebkitTextStrokeColor is counted by hand`() {
            Self.record("W3C.CSS.WebkitTextStrokeColor.description", expected: 0) { Benchmark.consume(Sample.strokeColor.description) }
        }
    }
#endif
