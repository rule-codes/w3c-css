#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSS_Pseudo_Classes
    import W3C_CSS_Selectors

    private enum Sample {
        static let string: String = "a"
        static let selector: W3C.CSS.Selector = W3C.CSS.Selector.universal
    }

    extension Allocations {
        @Test
        func `W3C.CSS.NthLastChild allocates what its result holds`() {
            Self.record("W3C.CSS.NthLastChild.init(formula:)", expected: 1) { Benchmark.consume(W3C.CSS.NthLastChild(formula: Sample.string)) }
        }

        @Test
        func `W3C.CSS.NthLastOfType allocates what its result holds`() {
            Self.record("W3C.CSS.NthLastOfType.init(formula:)", expected: 1) { Benchmark.consume(W3C.CSS.NthLastOfType(formula: Sample.string)) }
        }

        @Test
        func `W3C.CSS.Selector allocates what its result holds`() {
            Self.record("W3C.CSS.Selector.hover", expected: 1) { Benchmark.consume(Sample.selector.hover) }
            Self.record("W3C.CSS.Selector.active", expected: 1) { Benchmark.consume(Sample.selector.active) }
            Self.record("W3C.CSS.Selector.focus", expected: 1) { Benchmark.consume(Sample.selector.focus) }
            Self.record("W3C.CSS.Selector.focusVisible", expected: 1) { Benchmark.consume(Sample.selector.focusVisible) }
            Self.record("W3C.CSS.Selector.focusWithin", expected: 1) { Benchmark.consume(Sample.selector.focusWithin) }
            Self.record("W3C.CSS.Selector.firstChild", expected: 1) { Benchmark.consume(Sample.selector.firstChild) }
            Self.record("W3C.CSS.Selector.lastChild", expected: 1) { Benchmark.consume(Sample.selector.lastChild) }
            Self.record("W3C.CSS.Selector.checked", expected: 1) { Benchmark.consume(Sample.selector.checked) }
            Self.record("W3C.CSS.Selector.disabled", expected: 1) { Benchmark.consume(Sample.selector.disabled) }
            Self.record("W3C.CSS.Selector.popoverOpen", expected: 1) { Benchmark.consume(Sample.selector.popoverOpen) }
        }
    }
#endif
