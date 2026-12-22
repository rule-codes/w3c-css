#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSS_Pseudo_Elements
    import W3C_CSS_Selectors

    private enum Sample {
        static let element: W3C.CSS.Selector.Pseudo.Element = W3C.CSS.Selector.Pseudo.Element.before
        static let selector: W3C.CSS.Selector = W3C.CSS.Selector.universal
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Selector allocates what its result holds`() {
            Self.record("W3C.CSS.Selector.pseudo(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Selector.pseudo(Sample.element)) }
            Self.record("W3C.CSS.Selector.before", expected: 1) { Benchmark.consume(Sample.selector.before) }
            Self.record("W3C.CSS.Selector.after", expected: 1) { Benchmark.consume(Sample.selector.after) }
        }
    }
#endif
