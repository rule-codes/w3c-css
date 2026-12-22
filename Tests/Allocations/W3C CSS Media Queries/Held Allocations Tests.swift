#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSS_Media_Queries
    import W3C_CSS_Syntax
    import W3C_CSS_Values

    private enum Sample {
        static let category: W3C.CSS.Media.Category = W3C.CSS.Media.Category.all
        static let media: W3C.CSS.Media = W3C.CSS.Media.all
        static let media2: W3C.CSS.Media? = Sample.media
        static let lengthPercentage: W3C.CSS.LengthPercentage = W3C.CSS.LengthPercentage.auto
        static let orientation: W3C.CSS.Media.Orientation = W3C.CSS.Media.Orientation.portrait
        static let colorScheme: W3C.CSS.Media.ColorScheme = W3C.CSS.Media.ColorScheme.light
        static let contrast: W3C.CSS.Media.Contrast = W3C.CSS.Media.Contrast.more
        static let hoverCapability: W3C.CSS.Media.HoverCapability = W3C.CSS.Media.HoverCapability.hover
        static let pointerCapability: W3C.CSS.Media.PointerCapability = W3C.CSS.Media.PointerCapability.none
        static let displayMode: W3C.CSS.Media.DisplayMode = W3C.CSS.Media.DisplayMode.fullscreen
        static let double: Swift.Double = 1.5
        static let resolution: W3C.CSS.Resolution = W3C.CSS.Resolution.dpi(Sample.double)
        static let scriptingState: W3C.CSS.Media.ScriptingState = W3C.CSS.Media.ScriptingState.enabled
        static let updateFrequency: W3C.CSS.Media.UpdateFrequency = W3C.CSS.Media.UpdateFrequency.none
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Media allocates what its result holds`() {
            Self.record("W3C.CSS.Media.init(_: Category)", expected: 1) { Benchmark.consume(W3C.CSS.Media(Sample.category)) }
            Self.record("W3C.CSS.Media.and(_:)", expected: 1) { Benchmark.consume(Sample.media.and(Sample.media2)) }
            Self.record("W3C.CSS.Media.not()", expected: 1) { Benchmark.consume(Sample.media.not()) }
            Self.record("W3C.CSS.Media.only()", expected: 1) { Benchmark.consume(Sample.media.only()) }
            Self.record("W3C.CSS.Media.or(_:)", expected: 1) { Benchmark.consume(Sample.media.or(Sample.media2)) }
            Self.record("W3C.CSS.Media.width(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.width(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Media.minWidth(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.minWidth(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Media.maxWidth(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.maxWidth(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Media.height(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.height(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Media.minHeight(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.minHeight(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Media.maxHeight(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.maxHeight(Sample.lengthPercentage)) }
            Self.record("W3C.CSS.Media.orientation(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.orientation(Sample.orientation)) }
            Self.record("W3C.CSS.Media.prefersColorScheme(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.prefersColorScheme(Sample.colorScheme)) }
            Self.record("W3C.CSS.Media.prefersReducedMotion(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.prefersReducedMotion()) }
            Self.record("W3C.CSS.Media.prefersContrast(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.prefersContrast(Sample.contrast)) }
            Self.record("W3C.CSS.Media.prefersReducedTransparency(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.prefersReducedTransparency()) }
            Self.record("W3C.CSS.Media.forcedColors(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.forcedColors()) }
            Self.record("W3C.CSS.Media.prefersReducedData(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.prefersReducedData()) }
            Self.record("W3C.CSS.Media.hover(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.hover(Sample.hoverCapability)) }
            Self.record("W3C.CSS.Media.anyHover(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.anyHover(Sample.hoverCapability)) }
            Self.record("W3C.CSS.Media.pointer(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.pointer(Sample.pointerCapability)) }
            Self.record("W3C.CSS.Media.anyPointer(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.anyPointer(Sample.pointerCapability)) }
            Self.record("W3C.CSS.Media.displayMode(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.displayMode(Sample.displayMode)) }
            Self.record("W3C.CSS.Media.resolution(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.resolution(Sample.resolution)) }
            Self.record("W3C.CSS.Media.minResolution(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.minResolution(Sample.resolution)) }
            Self.record("W3C.CSS.Media.maxResolution(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.maxResolution(Sample.resolution)) }
            Self.record("W3C.CSS.Media.scripting(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.scripting(Sample.scriptingState)) }
            Self.record("W3C.CSS.Media.update(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Media.update(Sample.updateFrequency)) }
            Self.record("W3C.CSS.Media.&&(_:_:)", expected: 1) { Benchmark.consume((Sample.media && Sample.media2)) }
            Self.record("W3C.CSS.Media.||(_:_:)", expected: 1) { Benchmark.consume((Sample.media || Sample.media2)) }
            Self.record("W3C.CSS.Media.prefix !(_:)", expected: 1) { Benchmark.consume((!Sample.media)) }
        }
    }
#endif
