#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII
    import Benchmark
    import Binary
    import Byte
    import Cardinal
    import Formatter
    import Geometry
    import Linear
    import Numeric
    import Ordinal
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSSOM
    import W3C_Compositing

    private enum Sample {
        static let string: String = "a"
        static let declaration = W3C.CSS.Declaration(W3C.CSS.BackfaceVisibility.visible).important
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Quotes allocates what its result holds`() {
            Self.record("W3C.CSS.Quotes.pair(_:_:)", expected: 1) { Benchmark.consume(W3C.CSS.Quotes.pair(Sample.string, Sample.string)) }
        }

        @Test
        func `W3C.CSS.Declaration writes its text into one string`() {
            Self.record("W3C.CSS.Declaration.description", expected: 1) { Benchmark.consume(Sample.declaration.description) }
        }
    }
#endif
