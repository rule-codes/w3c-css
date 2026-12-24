#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS

    private struct Baseline: W3C.CSS.BaselinePositionConvertible {
        let position: W3C.CSS.BaselinePosition

        static func baseline(_ position: W3C.CSS.BaselinePosition) -> Self { Self(position: position) }
    }

    extension Allocations {
        @Test
        func `W3C.CSS.BaselinePositionConvertible is counted by hand`() {
            Self.record("W3C.CSS.BaselinePositionConvertible.baseline", expected: 0) { Benchmark.consume(Baseline.baseline as Baseline) }
        }
    }
#endif
