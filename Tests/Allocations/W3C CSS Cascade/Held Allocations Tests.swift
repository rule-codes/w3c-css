#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Cascade
    import W3C_CSS_Selectors
    import W3C_CSS_Syntax

    private enum Sample {
        static let string: String = "a"
        static let name: W3C.CSS.Declaration.Name = W3C.CSS.Declaration.Name(Sample.string)
        static let declaration: W3C.CSS.Declaration = W3C.CSS.Declaration(name: Sample.name, value: Sample.string)
        static let condition: W3C.CSS.Supports.Condition = W3C.CSS.Supports.Condition.declaration(Sample.declaration)
        static let supports: W3C.CSS.Supports = W3C.CSS.Supports(Sample.condition)
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Layer allocates what its result holds`() {
            Self.record("W3C.CSS.Layer.init(_:)", expected: 2) { Benchmark.consume(W3C.CSS.Layer(Sample.string)) }
            Self.record("W3C.CSS.Layer.declaring(_:)", expected: 2) { Benchmark.consume(W3C.CSS.Layer.declaring(Sample.string)) }
            Self.record("W3C.CSS.Layer.nested(_:_:)", expected: 2) { Benchmark.consume(W3C.CSS.Layer.nested(Sample.string, Sample.string)) }
        }

        @Test
        func `W3C.CSS.Supports allocates what its result holds`() {
            Self.record("W3C.CSS.Supports.not(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Supports.not(Sample.supports)) }
            Self.record("W3C.CSS.Supports.and(_:)", expected: 1) { Benchmark.consume(Sample.supports.and(Sample.supports)) }
            Self.record("W3C.CSS.Supports.or(_:)", expected: 1) { Benchmark.consume(Sample.supports.or(Sample.supports)) }
        }
    }
#endif
