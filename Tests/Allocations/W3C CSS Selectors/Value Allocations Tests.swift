#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Selectors

    private enum Name: String {
        case header
    }

    private enum Sample {
        static let selector = W3C.CSS.Selector.universal
        static let relative = W3C.CSS.Selector.Relative(.child, .universal)
        static let relatives = [W3C.CSS.Selector.Relative(.child, .universal)]
        static let element = W3C.CSS.Selector.Pseudo.Element("before")
        static let name = Name.header
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Selector.Nth is counted by hand`() {
            Self.record("W3C.CSS.Selector.Nth.init(step:offset:)", expected: 0) { Benchmark.consume(W3C.CSS.Selector.Nth(step: 2, offset: 1)) }
        }

        @Test
        func `W3C.CSS.Selector.Pseudo.Class is counted by hand`() {
            Self.record("W3C.CSS.Selector.Pseudo.Class.has(_:)", expected: 0) { Benchmark.consume(W3C.CSS.Selector.Pseudo.Class.has(Sample.relatives)) }
        }

        @Test
        func `W3C.CSS.Selector.Pseudo.Element is counted by hand`() {
            Self.record("W3C.CSS.Selector.Pseudo.Element.description", expected: 0) { Benchmark.consume(Sample.element.description) }
        }

        @Test
        func `W3C.CSS.Selector.Relative is counted by hand`() {
            Self.record("W3C.CSS.Selector.Relative.description", expected: 0) { Benchmark.consume(Sample.relative.description) }
            Self.record("W3C.CSS.Selector.Relative.init(_:_:)", expected: 0) { Benchmark.consume(W3C.CSS.Selector.Relative(.child, Sample.selector)) }
        }

        @Test
        func `W3C.CSS.Selector is counted by hand`() {
            Self.record("W3C.CSS.Selector.`class`(_: Name)", expected: 1) { Benchmark.consume(W3C.CSS.Selector.class(Sample.name)) }
            Self.record("W3C.CSS.Selector.`class`(_: Name)", expected: 1) { Benchmark.consume(Sample.selector.class(Sample.name)) }
            Self.record("W3C.CSS.Selector.has(_:)", expected: 2) { Benchmark.consume(Sample.selector.has(Sample.relative)) }
            Self.record("W3C.CSS.Selector.pseudo(_: Pseudo.Element)", expected: 1) { Benchmark.consume(Sample.selector.pseudo(Sample.element)) }
        }

        @Test
        func `reading a text allocates its tokens`() {
            Self.record("W3C.CSS.Selector.Nth.init(parsing:)", expected: 1) {
                do throws(W3C.CSS.Selector.Error) {
                    Benchmark.consume(try W3C.CSS.Selector.Nth(parsing: "n"))
                } catch {
                    Benchmark.consume(error)
                }
            }
            Self.record("W3C.CSS.Selector.Simple.init(parsing:)", expected: 1) {
                do throws(W3C.CSS.Selector.Error) {
                    Benchmark.consume(try W3C.CSS.Selector.Simple(parsing: "a"))
                } catch {
                    Benchmark.consume(error)
                }
            }
        }

        @Test
        func `reading a selector allocates its tokens and the parts it holds`() {
            Self.record("W3C.CSS.Selector.init(parsing:)", expected: 2) {
                do throws(W3C.CSS.Selector.Error) {
                    Benchmark.consume(try W3C.CSS.Selector(parsing: "a"))
                } catch {
                    Benchmark.consume(error)
                }
            }
            Self.record("W3C.CSS.Selector.Compound.init(parsing:)", expected: 2) {
                do throws(W3C.CSS.Selector.Error) {
                    Benchmark.consume(try W3C.CSS.Selector.Compound(parsing: "a"))
                } catch {
                    Benchmark.consume(error)
                }
            }
            Self.record("W3C.CSS.Selector.Relative.init(parsing:)", expected: 2) {
                do throws(W3C.CSS.Selector.Error) {
                    Benchmark.consume(try W3C.CSS.Selector.Relative(parsing: "a"))
                } catch {
                    Benchmark.consume(error)
                }
            }
        }

        @Test
        func `reading a selector list allocates its tokens, its selectors and their parts`() {
            Self.record("W3C.CSS.Selector.List.init(parsing:)", expected: 3) {
                do throws(W3C.CSS.Selector.Error) {
                    Benchmark.consume(try W3C.CSS.Selector.List(parsing: "a"))
                } catch {
                    Benchmark.consume(error)
                }
            }
            Self.record("W3C.CSS.Selector.List.init(forgiving:)", expected: 3) { Benchmark.consume(W3C.CSS.Selector.List(forgiving: "a")) }
        }

        @Test
        func `W3C.CSS.TypeSelector is counted by hand`() {
            Self.record("W3C.CSS.TypeSelector.init(_: W3C.CSSOM.Ident)", expected: 0) { Benchmark.consume(W3C.CSS.TypeSelector("a" as W3C.CSSOM.Ident)) }
        }
    }
#endif
