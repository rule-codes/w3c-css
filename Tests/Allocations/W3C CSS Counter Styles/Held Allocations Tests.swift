#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Testing
    import W3C_CSS
    import W3C_CSS_Counter_Styles
    import W3C_CSS_Syntax

    private enum Sample {
        static let string: String = "a"
        static let counterStyle: W3C.CSS.CounterStyle = W3C.CSS.CounterStyle(Sample.string)
        static let system: W3C.CSS.CounterStyle.System = W3C.CSS.CounterStyle.System.cyclic
        static let strings: [String] = ["a", "b"]
        static let int: Int = 1
        static let intString: (Int, String) = (Sample.int, Sample.string)
        static let intStrings: [(Int, String)] = [Sample.intString]
        static let range: W3C.CSS.CounterStyle.Range = W3C.CSS.CounterStyle.Range.auto
        static let cardinal: Cardinal = 1
        static let speakAs: W3C.CSS.CounterStyle.SpeakAs = W3C.CSS.CounterStyle.SpeakAs.numbers
    }

    extension Allocations {
        @Test
        func `W3C.CSS.CounterStyle allocates what its result holds`() {
            Self.record("W3C.CSS.CounterStyle.system(_:)", expected: 1) { Benchmark.consume(Sample.counterStyle.system(Sample.system)) }
            Self.record("W3C.CSS.CounterStyle.symbols(_:)", expected: 1) { Benchmark.consume(Sample.counterStyle.symbols(Sample.strings)) }
            Self.record("W3C.CSS.CounterStyle.additiveSymbols(_:)", expected: 1) { Benchmark.consume(Sample.counterStyle.additiveSymbols(Sample.intStrings)) }
            Self.record("W3C.CSS.CounterStyle.negative(prefix:suffix:)", expected: 1) { Benchmark.consume(Sample.counterStyle.negative(prefix: Sample.string)) }
            Self.record("W3C.CSS.CounterStyle.prefix(_:)", expected: 1) { Benchmark.consume(Sample.counterStyle.prefix(Sample.string)) }
            Self.record("W3C.CSS.CounterStyle.suffix(_:)", expected: 1) { Benchmark.consume(Sample.counterStyle.suffix(Sample.string)) }
            Self.record("W3C.CSS.CounterStyle.range(_:)", expected: 1) { Benchmark.consume(Sample.counterStyle.range(Sample.range)) }
            Self.record("W3C.CSS.CounterStyle.pad(length:symbol:)", expected: 1) { Benchmark.consume(Sample.counterStyle.pad(length: Sample.cardinal, symbol: Sample.string)) }
            Self.record("W3C.CSS.CounterStyle.speakAs(_:)", expected: 1) { Benchmark.consume(Sample.counterStyle.speakAs(Sample.speakAs)) }
            Self.record("W3C.CSS.CounterStyle.fallback(_:)", expected: 1) { Benchmark.consume(Sample.counterStyle.fallback(Sample.string)) }
        }
    }
#endif
