#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C
    import W3C_CSS
    import W3C_CSS_Selectors

    private enum Sample {
        static let string: String = "a"
        static let typeSelector: W3C.CSS.TypeSelector = W3C.CSS.TypeSelector(Sample.string)
        static let attributeSelector: W3C.CSS.AttributeSelector = W3C.CSS.AttributeSelector(attribute: Sample.string)
        static let operatorValue: W3C.CSS.AttributeSelector.Operator = W3C.CSS.AttributeSelector.Operator.equal
        static let classValue: W3C.CSS.Selector.Pseudo.Class = W3C.CSS.Selector.Pseudo.Class.root
        static let selector: W3C.CSS.Selector = W3C.CSS.Selector.universal
        static let simple: W3C.CSS.Selector.Simple = W3C.CSS.Selector.Simple.universal
        static let combinator: W3C.CSS.Selector.Combinator = W3C.CSS.Selector.Combinator.descendant
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Selector allocates what its result holds`() {
            Self.record("W3C.CSS.Selector.type(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Selector.type(Sample.typeSelector)) }
            Self.record("W3C.CSS.Selector.`class`(_: String)", expected: 1) { Benchmark.consume(W3C.CSS.Selector.`class`(Sample.string)) }
            Self.record("W3C.CSS.Selector.id(_: String)", expected: 1) { Benchmark.consume(W3C.CSS.Selector.id(Sample.string)) }
            Self.record("W3C.CSS.Selector.attribute(_: W3C.CSS.AttributeSelector)", expected: 1) { Benchmark.consume(W3C.CSS.Selector.attribute(Sample.attributeSelector)) }
            Self.record("W3C.CSS.Selector.attribute(_: String)", expected: 1) { Benchmark.consume(W3C.CSS.Selector.attribute(Sample.string)) }
            Self.record("W3C.CSS.Selector.attribute(_: String, _: W3C.CSS.AttributeSelector.Operator, _: String)", expected: 1) {
                Benchmark.consume(W3C.CSS.Selector.attribute(Sample.string, Sample.operatorValue, Sample.string))
            }
            Self.record("W3C.CSS.Selector.pseudo(_: Pseudo.Class)", expected: 1) { Benchmark.consume(W3C.CSS.Selector.pseudo(Sample.classValue)) }
            Self.record("W3C.CSS.Selector.and(_:)", expected: 1) { Benchmark.consume(Sample.selector.and(Sample.simple)) }
            Self.record("W3C.CSS.Selector.`class`(_: String)", expected: 1) { Benchmark.consume(Sample.selector.`class`(Sample.string)) }
            Self.record("W3C.CSS.Selector.id(_: String)", expected: 1) { Benchmark.consume(Sample.selector.id(Sample.string)) }
            Self.record("W3C.CSS.Selector.attribute(_: W3C.CSS.AttributeSelector)", expected: 1) { Benchmark.consume(Sample.selector.attribute(Sample.attributeSelector)) }
            Self.record("W3C.CSS.Selector.attribute(_: String)", expected: 1) { Benchmark.consume(Sample.selector.attribute(Sample.string)) }
            Self.record("W3C.CSS.Selector.attribute(_: String, _: W3C.CSS.AttributeSelector.Operator, _: String)", expected: 1) {
                Benchmark.consume(Sample.selector.attribute(Sample.string, Sample.operatorValue, Sample.string))
            }
            Self.record("W3C.CSS.Selector.pseudo(_: Pseudo.Class)", expected: 1) { Benchmark.consume(Sample.selector.pseudo(Sample.classValue)) }
            Self.record("W3C.CSS.Selector.not(_:)", expected: 2) { Benchmark.consume(Sample.selector.not(Sample.selector)) }
            Self.record("W3C.CSS.Selector.`is`(_:)", expected: 2) { Benchmark.consume(Sample.selector.`is`(Sample.selector)) }
            Self.record("W3C.CSS.Selector.`where`(_:)", expected: 2) { Benchmark.consume(Sample.selector.`where`(Sample.selector)) }
            Self.record("W3C.CSS.Selector.joined(_:_:)", expected: 1) { Benchmark.consume(Sample.selector.joined(Sample.combinator, Sample.selector)) }
            Self.record("W3C.CSS.Selector.descendant(_:)", expected: 1) { Benchmark.consume(Sample.selector.descendant(Sample.selector)) }
            Self.record("W3C.CSS.Selector.child(_:)", expected: 1) { Benchmark.consume(Sample.selector.child(Sample.selector)) }
            Self.record("W3C.CSS.Selector.next(_:)", expected: 1) { Benchmark.consume(Sample.selector.next(Sample.selector)) }
            Self.record("W3C.CSS.Selector.subsequent(_:)", expected: 1) { Benchmark.consume(Sample.selector.subsequent(Sample.selector)) }
        }
    }
#endif
