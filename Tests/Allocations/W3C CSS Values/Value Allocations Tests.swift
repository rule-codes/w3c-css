#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Values

    private enum Amount: W3C.CSS.NumberConvertible, W3C.CSS.AnchorConvertible {
        case number(W3C.CSS.Number)
    }

    private enum Extent: W3C.CSS.LengthPercentageConvertible {
        case lengthPercentage(W3C.CSS.LengthPercentage)
    }

    private enum Sample {
        static let anchor = W3C.CSS.Anchor(nil, .top)
        static let calculation = W3C.CSS.Calculation.length(1, .px)
    }

    extension Allocations {
        @Test
        func `W3C.CSS.AnchorConvertible is counted by hand`() {
            Self.record("W3C.CSS.AnchorConvertible.anchor(_:)", expected: 1) { Benchmark.consume(Amount.anchor(Sample.anchor)) }
            Self.record("W3C.CSS.AnchorConvertible.anchor(_:_:fallback:)", expected: 1) { Benchmark.consume(Amount.anchor(nil, .top)) }
        }

        @Test
        func `W3C.CSS.Anchor is counted by hand`() {
            Self.record("W3C.CSS.Anchor.description", expected: 0) { Benchmark.consume(Sample.anchor.description) }
            Self.record("W3C.CSS.Anchor.init(_:_:fallback:)", expected: 0) { Benchmark.consume(W3C.CSS.Anchor(nil, .top)) }
        }

        @Test
        func `W3C.CSS.Color is counted by hand`() {
            Self.record("W3C.CSS.Color.rgb(red:green:blue:)", expected: 0) { Benchmark.consume(W3C.CSS.Color.rgb(red: 1, green: 2, blue: 3)) }
            Self.record("W3C.CSS.Color.rgba(red:green:blue:alpha:)", expected: 0) { Benchmark.consume(W3C.CSS.Color.rgba(red: 1, green: 2, blue: 3, alpha: 0.5)) }
        }

        @Test
        func `W3C.CSS.Flex is counted by hand`() {
            Self.record("W3C.CSS.Flex.init(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.Flex(Int(1))) }
            Self.record("W3C.CSS.Flex.init(floatLiteral:)", expected: 0) { Benchmark.consume(W3C.CSS.Flex(floatLiteral: 1)) }
            Self.record("W3C.CSS.Flex.init(integerLiteral:)", expected: 0) { Benchmark.consume(W3C.CSS.Flex(integerLiteral: 1)) }
        }

        @Test
        func `W3C.CSS.HexColor is counted by hand`() {
            Self.record("W3C.CSS.HexColor.rgb(_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.HexColor.rgb(1, 2, 3)) }
            Self.record("W3C.CSS.HexColor.rgba(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.HexColor.rgba(1, 2, 3, 0.5)) }
        }

        @Test
        func `W3C.CSS.Hue is counted by hand`() {
            Self.record("W3C.CSS.Hue.init(floatLiteral:)", expected: 0) { Benchmark.consume(W3C.CSS.Hue(floatLiteral: 1)) }
            Self.record("W3C.CSS.Hue.init(integerLiteral:)", expected: 0) { Benchmark.consume(W3C.CSS.Hue(integerLiteral: 1)) }
        }

        @Test
        func `W3C.CSS.Length is counted by hand`() {
            Self.record("W3C.CSS.Length.init(exactly:)", expected: 0) { Benchmark.consume(W3C.CSS.Length(exactly: 1)) }
        }

        @Test
        func `W3C.CSS.Integer is counted by hand`() {
            Self.record("W3C.CSS.Integer.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.Integer(1)) }
        }

        @Test
        func `W3C.CSS.LengthPercentage is counted by hand`() {
            Self.record("W3C.CSS.LengthPercentage.em(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.LengthPercentage.em(Int(1))) }
            Self.record("W3C.CSS.LengthPercentage.init(floatLiteral:)", expected: 0) { Benchmark.consume(W3C.CSS.LengthPercentage(floatLiteral: 1)) }
            Self.record("W3C.CSS.LengthPercentage.init(integerLiteral:)", expected: 0) { Benchmark.consume(W3C.CSS.LengthPercentage(integerLiteral: 1)) }
            Self.record("W3C.CSS.LengthPercentage.percentage(_:)", expected: 0) { Benchmark.consume(W3C.CSS.LengthPercentage.percentage(Int(1))) }
            Self.record("W3C.CSS.LengthPercentage.px(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.LengthPercentage.px(Int(1))) }
            Self.record("W3C.CSS.LengthPercentage.rem(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.LengthPercentage.rem(Int(1))) }
        }

        @Test
        func `W3C.CSS.LengthPercentageConvertible is counted by hand`() {
            Self.record("W3C.CSS.LengthPercentageConvertible.calc(_:)", expected: 0) { Benchmark.consume(Extent.calc(Sample.calculation)) }
        }

        @Test
        func `W3C.CSS.Number is counted by hand`() {
            Self.record("W3C.CSS.Number.init(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.Number(Int(1))) }
        }

        @Test
        func `W3C.CSS.NumberConvertible is counted by hand`() {
            Self.record("W3C.CSS.NumberConvertible.calc(_:)", expected: 0) { Benchmark.consume(Amount.calc(Sample.calculation)) }
            Self.record("W3C.CSS.NumberConvertible.init(_: some BinaryInteger)", expected: 0) { Benchmark.consume(Amount(Int(1))) }
            Self.record("W3C.CSS.NumberConvertible.zero", expected: 0) { Benchmark.consume(Amount.zero) }
        }

        @Test
        func `W3C.CSS.NumberPercentage is counted by hand`() {
            Self.record("W3C.CSS.NumberPercentage.init(floatLiteral:)", expected: 0) { Benchmark.consume(W3C.CSS.NumberPercentage(floatLiteral: 1)) }
            Self.record("W3C.CSS.NumberPercentage.init(integerLiteral:)", expected: 0) { Benchmark.consume(W3C.CSS.NumberPercentage(integerLiteral: 1)) }
        }

        @Test
        func `W3C.CSS.Percentage is counted by hand`() {
            Self.record("W3C.CSS.Percentage.init(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.Percentage(Int(1))) }
        }

        @Test
        func `W3C.CSS.Pixels is counted by hand`() {
            Self.record("W3C.CSS.Pixels.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.Pixels(1)) }
        }

        @Test
        func `W3C.CSS.Ratio is counted by hand`() {
            Self.record("W3C.CSS.Ratio.init(_: some BinaryInteger)", expected: 0) { Benchmark.consume(Result { try W3C.CSS.Ratio(Int(1)) }) }
            Self.record("W3C.CSS.Ratio.init(_: some BinaryInteger, _: some BinaryInteger)", expected: 0) { Benchmark.consume(Result { try W3C.CSS.Ratio(Int(16), Int(9)) }) }
        }
    }
#endif
