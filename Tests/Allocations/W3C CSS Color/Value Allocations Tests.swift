#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Color
    import W3C_CSS_Values

    private enum Sample {
        static let profile = W3C.CSS.ColorProfile("a")
        static let flood = W3C.CSS.FloodColor.color(.named(.black))
        static let url: W3C.CSSOM.Url = "a.icc"
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Color.Property.Safe is counted by hand`() {
            Self.record("W3C.CSS.Color.Property.Safe.rgb(_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.Color.Property.Safe.rgb(1, 2, 3)) }
            Self.record("W3C.CSS.Color.Property.Safe.rgba(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.Color.Property.Safe.rgba(1, 2, 3, 0.5)) }
        }

        @Test
        func `W3C.CSS.Color.Property is counted by hand`() {
            Self.record("W3C.CSS.Color.Property.validatedRGB(_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.Color.Property.validatedRGB(1, 2, 3)) }
            Self.record("W3C.CSS.Color.Property.validatedRGBA(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.Color.Property.validatedRGBA(1, 2, 3, 0.5)) }
        }

        @Test
        func `W3C.CSS.ColorConvertible is counted by hand`() {
            Self.record("W3C.CSS.ColorConvertible.rgb(_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.FloodColor.rgb(1, 2, 3)) }
            Self.record("W3C.CSS.ColorConvertible.rgb(red:green:blue:)", expected: 0) { Benchmark.consume(W3C.CSS.FloodColor.rgb(red: 1, green: 2, blue: 3)) }
            Self.record("W3C.CSS.ColorConvertible.rgba(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.FloodColor.rgba(1, 2, 3, 0.5)) }
            Self.record("W3C.CSS.ColorConvertible.rgba(red:green:blue:alpha:)", expected: 0) { Benchmark.consume(W3C.CSS.FloodColor.rgba(red: 1, green: 2, blue: 3, alpha: 0.5)) }
        }

        @Test
        func `W3C.CSS.ColorProfile is counted by hand`() {
            Self.record("W3C.CSS.ColorProfile.src(_:)", expected: 1) { Benchmark.consume(Sample.profile.src(Sample.url)) }
        }

        @Test
        func `W3C.CSS.ColorValidation is counted by hand`() {
            Self.record("W3C.CSS.ColorValidation.validateRGB(_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.ColorValidation.validateRGB(1, 2, 3)) }
            Self.record("W3C.CSS.ColorValidation.validateRGBA(_:_:_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.ColorValidation.validateRGBA(1, 2, 3, 0.5)) }
        }

        @Test
        func `W3C.CSS.FloodColor is counted by hand`() {
            Self.record("W3C.CSS.FloodColor.description", expected: 0) { Benchmark.consume(Sample.flood.description) }
        }
    }
#endif
