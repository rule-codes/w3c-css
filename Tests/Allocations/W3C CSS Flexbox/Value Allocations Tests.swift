#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Flexbox
    import W3C_CSS_Values

    private enum Sample {
        static let flex = W3C.CSS.Flex.Property.auto
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Flex.Property is counted by hand`() {
            Self.record("W3C.CSS.Flex.Property.description", expected: 0) { Benchmark.consume(Sample.flex.description) }
        }
    }
#endif
