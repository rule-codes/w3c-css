#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSS_Positioning
    import W3C_CSS_Syntax
    import W3C_CSS_Values

    private enum Sample {
        static let strings: [String] = ["a", "b"]
        static let string: String = "a"
        static let positionTry: W3C.CSS.PositionTry = W3C.CSS.PositionTry.named(Sample.string)
        static let positionArea: W3C.CSS.PositionArea = W3C.CSS.PositionArea.none
        static let positionAreaValue: W3C.CSS.PositionTry.PositionAreaValue = W3C.CSS.PositionTry.PositionAreaValue.none
        static let anchorValue: W3C.CSS.PositionTry.AnchorValue = W3C.CSS.PositionTry.AnchorValue.anchor(Sample.string)
        static let lengthPercentage: W3C.CSS.LengthPercentage = W3C.CSS.LengthPercentage.auto
        static let selfAlignment: W3C.CSS.PositionTry.SelfAlignment = W3C.CSS.PositionTry.SelfAlignment.auto
    }

    extension Allocations {
        @Test
        func `W3C.CSS.AnchorName allocates what its result holds`() {
            Self.record("W3C.CSS.AnchorName.customs(_:)", expected: 1) { Benchmark.consume(W3C.CSS.AnchorName.customs(Sample.strings)) }
        }

        @Test
        func `W3C.CSS.PositionTry allocates what its result holds`() {
            Self.record("W3C.CSS.PositionTry.positionAnchor(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.positionAnchor(Sample.string)) }
            Self.record("W3C.CSS.PositionTry.positionArea(_: W3C.CSS.PositionArea)", expected: 1) { Benchmark.consume(Sample.positionTry.positionArea(Sample.positionArea)) }
            Self.record("W3C.CSS.PositionTry.positionArea(_: PositionAreaValue)", expected: 1) { Benchmark.consume(Sample.positionTry.positionArea(Sample.positionAreaValue)) }
            Self.record("W3C.CSS.PositionTry.top(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.top(Sample.anchorValue)) }
            Self.record("W3C.CSS.PositionTry.right(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.right(Sample.anchorValue)) }
            Self.record("W3C.CSS.PositionTry.bottom(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.bottom(Sample.anchorValue)) }
            Self.record("W3C.CSS.PositionTry.left(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.left(Sample.anchorValue)) }
            Self.record("W3C.CSS.PositionTry.inset(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.inset(Sample.anchorValue)) }
            Self.record("W3C.CSS.PositionTry.width(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.width(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.PositionTry.height(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.height(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.PositionTry.margin(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.margin(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.PositionTry.margin(_:_:_:_:)", expected: 2) {
                Benchmark.consume(Sample.positionTry.margin(Sample.lengthPercentage, Sample.lengthPercentage, Sample.lengthPercentage, Sample.lengthPercentage))
            }
            Self.record("W3C.CSS.PositionTry.alignSelf(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.alignSelf(Sample.selfAlignment)) }
            Self.record("W3C.CSS.PositionTry.justifySelf(_:)", expected: 1) { Benchmark.consume(Sample.positionTry.justifySelf(Sample.selfAlignment)) }
        }
    }
#endif
