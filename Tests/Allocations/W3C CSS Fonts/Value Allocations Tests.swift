#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Fonts
    import W3C_CSS_Values

    private enum Sample {
        static let face = W3C.CSS.FontFace()
        static let values = W3C.CSS.FontFeatureValues("a")
        static let features: KeyValuePairs<String, Int> = ["a": 1]
        static let optionalFeatures: KeyValuePairs<String, W3C.CSS.FeatureValue?> = ["a": .on]
        static let sets: KeyValuePairs<String, [Int]> = ["a": [1]]
        static let variants: KeyValuePairs<String, (Int, Int?)> = ["a": (1, nil)]
        static let axes: KeyValuePairs<String, Double> = ["wght": 400]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.FontFace is counted by hand`() {
            Self.record("W3C.CSS.FontFace.fontStretch(_:)", expected: 1) { Benchmark.consume(Sample.face.fontStretch(.normal)) }
            Self.record("W3C.CSS.FontFace.fontStyle(_:)", expected: 1) { Benchmark.consume(Sample.face.fontStyle(.italic)) }
            Self.record("W3C.CSS.FontFace.fontWeight(_:)", expected: 1) { Benchmark.consume(Sample.face.fontWeight(.bold)) }
        }

        @Test
        func `W3C.CSS.FontFeatureSettings is counted by hand`() {
            Self.record("W3C.CSS.FontFeatureSettings.init(_: KeyValuePairs<String, FeatureValue?>)", expected: 1) { Benchmark.consume(W3C.CSS.FontFeatureSettings(Sample.optionalFeatures)) }
            Self.record("W3C.CSS.FontFeatureSettings.init(_: KeyValuePairs<String, Int>)", expected: 1) { Benchmark.consume(W3C.CSS.FontFeatureSettings(Sample.features)) }
            Self.record("W3C.CSS.FontFeatureSettings.stylisticSet(_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontFeatureSettings.stylisticSet(1)) }
        }

        @Test
        func `W3C.CSS.FontFeatureValues is counted by hand`() {
            Self.record("W3C.CSS.FontFeatureValues.annotation(_:)", expected: 2) { Benchmark.consume(Sample.values.annotation(Sample.features)) }
            Self.record("W3C.CSS.FontFeatureValues.characterVariant(_:)", expected: 2) { Benchmark.consume(Sample.values.characterVariant(Sample.variants)) }
            Self.record("W3C.CSS.FontFeatureValues.ornaments(_:)", expected: 2) { Benchmark.consume(Sample.values.ornaments(Sample.features)) }
            Self.record("W3C.CSS.FontFeatureValues.styleset(_:)", expected: 2) { Benchmark.consume(Sample.values.styleset(Sample.sets)) }
            Self.record("W3C.CSS.FontFeatureValues.stylistic(_:)", expected: 2) { Benchmark.consume(Sample.values.stylistic(Sample.features)) }
            Self.record("W3C.CSS.FontFeatureValues.swash(_:)", expected: 2) { Benchmark.consume(Sample.values.swash(Sample.features)) }
        }

        @Test
        func `W3C.CSS.FontPaletteValues is counted by hand`() {
            Self.record("W3C.CSS.FontPaletteValues.init(_: W3C.CSSOM.DashedIdent)", expected: 0) { Benchmark.consume(W3C.CSS.FontPaletteValues("--a" as W3C.CSSOM.DashedIdent)) }
        }

        @Test
        func `W3C.CSS.FontVariationSettings is counted by hand`() {
            Self.record("W3C.CSS.FontVariationSettings.init(_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontVariationSettings(Sample.axes)) }
        }
    }
#endif
