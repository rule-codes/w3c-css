#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ordinal
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSS_Fonts
    import W3C_CSS_Syntax
    import W3C_CSS_Text
    import W3C_CSS_Values
    import W3C_CSS_Variables

    private enum Sample {
        static let fontFace: W3C.CSS.FontFace = W3C.CSS.FontFace()
        static let string: String = "a"
        // SAFETY: a value that is written once, before any count reads it.
        nonisolated(unsafe) static let source: W3C.CSS.FontFace.Source = W3C.CSS.FontFace.Source.local(Sample.string)
        // SAFETY: a value that is written once, before any count reads it.
        nonisolated(unsafe) static let sources: [W3C.CSS.FontFace.Source] = [Sample.source]
        static let fontDisplay: W3C.CSS.FontFace.FontDisplay = W3C.CSS.FontFace.FontDisplay.auto
        static let strings: [String] = ["a", "b"]
        static let int: Int = 1
        static let stringInt: (String, Int) = (Sample.string, Sample.int)
        static let stringInts: [(String, Int)] = [Sample.stringInt]
        static let percentage: W3C.CSS.Percentage = W3C.CSS.Percentage.zero
        static let genericFamily: W3C.CSS.GenericFamily = W3C.CSS.GenericFamily.serif
        static let featureValue: W3C.CSS.FeatureValue = W3C.CSS.FeatureValue.on
        static let featureValue2: W3C.CSS.FeatureValue? = Sample.featureValue
        static let fontPaletteValues: W3C.CSS.FontPaletteValues = W3C.CSS.FontPaletteValues(Sample.string)
        static let ordinal: Ordinal = 1
        static let color: W3C.CSS.Color = W3C.CSS.Color.currentColor
        static let color2: (Int, W3C.CSS.Color) = (Sample.int, Sample.color)
        static let colors: [(Int, W3C.CSS.Color)] = [Sample.color2]
        static let double: Swift.Double = 1.5
    }

    extension Allocations {
        @Test
        func `W3C.CSS.FontFace allocates what its result holds`() {
            Self.record("W3C.CSS.FontFace.fontFamily(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.fontFamily(Sample.string)) }
            Self.record("W3C.CSS.FontFace.src(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.src(Sample.sources)) }
            Self.record("W3C.CSS.FontFace.fontDisplay(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.fontDisplay(Sample.fontDisplay)) }
            Self.record("W3C.CSS.FontFace.unicodeRange(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.unicodeRange(Sample.strings)) }
            Self.record("W3C.CSS.FontFace.fontFeatureSettings(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.fontFeatureSettings(Sample.stringInts)) }
            Self.record("W3C.CSS.FontFace.fontVariationSettings(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.fontVariationSettings(Sample.stringInts)) }
            Self.record("W3C.CSS.FontFace.ascentOverride(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.ascentOverride(Sample.percentage)) }
            Self.record("W3C.CSS.FontFace.descentOverride(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.descentOverride(Sample.percentage)) }
            Self.record("W3C.CSS.FontFace.lineGapOverride(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.lineGapOverride(Sample.percentage)) }
            Self.record("W3C.CSS.FontFace.sizeAdjust(_:)", expected: 1) { Benchmark.consume(Sample.fontFace.sizeAdjust(Sample.percentage)) }
        }

        @Test
        func `W3C.CSS.FontFamily allocates what its result holds`() {
            Self.record("W3C.CSS.FontFamily.specific(_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontFamily.specific(Sample.string)) }
            Self.record("W3C.CSS.FontFamily.withFallback(_:fallback:)", expected: 1) { Benchmark.consume(W3C.CSS.FontFamily.withFallback(Sample.strings, fallback: Sample.genericFamily)) }
        }

        @Test
        func `W3C.CSS.FontFeatureSettings allocates what its result holds`() {
            Self.record("W3C.CSS.FontFeatureSettings.init(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontFeatureSettings(Sample.string, Sample.featureValue2)) }
        }

        @Test
        func `W3C.CSS.FontFeatureValues allocates what its result holds`() {
            Self.record("W3C.CSS.FontFeatureValues.init(_: String)", expected: 1) { Benchmark.consume(W3C.CSS.FontFeatureValues(Sample.string)) }
        }

        @Test
        func `W3C.CSS.FontPaletteValues allocates what its result holds`() {
            Self.record("W3C.CSS.FontPaletteValues.fontFamily(_:)", expected: 1) { Benchmark.consume(Sample.fontPaletteValues.fontFamily(Sample.string)) }
            Self.record("W3C.CSS.FontPaletteValues.basePalette(_: Ordinal)", expected: 1) { Benchmark.consume(Sample.fontPaletteValues.basePalette(Sample.ordinal)) }
            Self.record("W3C.CSS.FontPaletteValues.basePalette(_: String)", expected: 1) { Benchmark.consume(Sample.fontPaletteValues.basePalette(Sample.string)) }
            Self.record("W3C.CSS.FontPaletteValues.overrideColors(_:)", expected: 1) { Benchmark.consume(Sample.fontPaletteValues.overrideColors(Sample.colors)) }
        }

        @Test
        func `W3C.CSS.FontVariationSettings allocates what its result holds`() {
            Self.record("W3C.CSS.FontVariationSettings.init(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontVariationSettings(Sample.string, Sample.double)) }
            Self.record("W3C.CSS.FontVariationSettings.weight(_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontVariationSettings.weight(Sample.double)) }
            Self.record("W3C.CSS.FontVariationSettings.width(_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontVariationSettings.width(Sample.double)) }
            Self.record("W3C.CSS.FontVariationSettings.slant(_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontVariationSettings.slant(Sample.double)) }
            Self.record("W3C.CSS.FontVariationSettings.italic(_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontVariationSettings.italic(Sample.double)) }
            Self.record("W3C.CSS.FontVariationSettings.opticalSize(_:)", expected: 1) { Benchmark.consume(W3C.CSS.FontVariationSettings.opticalSize(Sample.double)) }
        }
    }
#endif
