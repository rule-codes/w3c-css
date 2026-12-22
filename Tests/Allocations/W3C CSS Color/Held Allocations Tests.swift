#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSS_Color
    import W3C_CSS_Syntax
    import W3C_CSS_Values
    import W3C_CSS_Variables

    private enum Sample {
        static let colorProfile: W3C.CSS.ColorProfile = W3C.CSS.ColorProfile.deviceCMYK
        static let renderingIntent: W3C.CSS.ColorProfile.RenderingIntent = W3C.CSS.ColorProfile.RenderingIntent.relativeColorimetric
        static let colorSchemeValue: W3C.CSS.ColorSchemeValue = W3C.CSS.ColorSchemeValue.light
    }

    extension Allocations {
        @Test
        func `W3C.CSS.ColorProfile allocates what its result holds`() {
            Self.record("W3C.CSS.ColorProfile.renderingIntent(_:)", expected: 1) { Benchmark.consume(Sample.colorProfile.renderingIntent(Sample.renderingIntent)) }
        }

        @Test
        func `W3C.CSS.ColorScheme allocates what its result holds`() {
            Self.record("W3C.CSS.ColorScheme.scheme(_:override:)", expected: 1) { Benchmark.consume(W3C.CSS.ColorScheme.scheme(Sample.colorSchemeValue)) }
        }
    }
#endif
