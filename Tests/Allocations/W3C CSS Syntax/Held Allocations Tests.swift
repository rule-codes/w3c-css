#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Selectors
    import W3C_CSS_Syntax
    import W3C_CSS_Values

    private enum Sample {
        static let string: String = "a"
        static let property: W3C.CSS.Rule.Property = W3C.CSS.Rule.Property.define(Sample.string)
        static let syntaxType: W3C.CSS.Rule.Property.SyntaxType = W3C.CSS.Rule.Property.SyntaxType.universal
        static let inheritance: W3C.CSS.Rule.Property.Inheritance = W3C.CSS.Rule.Property.Inheritance.inherited
        static let color: W3C.CSS.Color = W3C.CSS.Color.currentColor
        static let length: W3C.CSS.Length = W3C.CSS.Length.auto
        static let lengthPercentage: W3C.CSS.LengthPercentage = W3C.CSS.LengthPercentage.auto
        static let selector: W3C.CSS.Selector = W3C.CSS.Selector.universal
        static let scope: W3C.CSS.Rule.Scope = W3C.CSS.Rule.Scope.inline
        static let name: W3C.CSS.Declaration.Name = W3C.CSS.Declaration.Name(Sample.string)
        static let declaration: W3C.CSS.Declaration = W3C.CSS.Declaration(name: Sample.name, value: Sample.string)
        static let declarations: [W3C.CSS.Declaration] = [Sample.declaration]
    }

    extension Allocations {
        @Test
        func `W3C.CSS.DescriptorRule allocates what its result holds`() {
            Self.record("W3C.CSS.DescriptorRule.setting(_:_:)", expected: 1) { Benchmark.consume(Sample.property.setting(Sample.string, Sample.string)) }
        }

        @Test
        func `W3C.CSS.Rule.Property allocates what its result holds`() {
            Self.record("W3C.CSS.Rule.Property.syntax(_: SyntaxType)", expected: 1) { Benchmark.consume(Sample.property.syntax(Sample.syntaxType)) }
            Self.record("W3C.CSS.Rule.Property.syntax(_: String)", expected: 1) { Benchmark.consume(Sample.property.syntax(Sample.string)) }
            Self.record("W3C.CSS.Rule.Property.inherits(_:)", expected: 1) { Benchmark.consume(Sample.property.inherits(Sample.inheritance)) }
            Self.record("W3C.CSS.Rule.Property.initialValue(_: String)", expected: 1) { Benchmark.consume(Sample.property.initialValue(Sample.string)) }
            Self.record("W3C.CSS.Rule.Property.initialValue(_: W3C.CSS.Color)", expected: 1) { Benchmark.consume(Sample.property.initialValue(Sample.color)) }
            Self.record("W3C.CSS.Rule.Property.initialValue(_: W3C.CSS.Length)", expected: 1) { Benchmark.consume(Sample.property.initialValue(Sample.length)) }
            Self.record("W3C.CSS.Rule.Property.initialValue(_: W3C.CSS.LengthPercentage)", expected: 1) { Benchmark.consume(Sample.property.initialValue(Sample.lengthPercentage)) }
        }

        @Test
        func `W3C.CSS.Rule.Scope allocates what its result holds`() {
            Self.record("W3C.CSS.Rule.Scope.root(_:)", expected: 1) { Benchmark.consume(W3C.CSS.Rule.Scope.root(Sample.selector)) }
            Self.record("W3C.CSS.Rule.Scope.limit(_:)", expected: 1) { Benchmark.consume(Sample.scope.limit(Sample.selector)) }
        }

        @Test
        func `W3C.CSS.Rule allocates what its result holds`() {
            Self.record("W3C.CSS.Rule.style(_: W3C.CSS.Selector, _: [W3C.CSS.Declaration], rules: [W3C.CSS.Rule])", expected: 1) {
                Benchmark.consume(W3C.CSS.Rule.style(Sample.selector, Sample.declarations))
            }
        }
    }
#endif
