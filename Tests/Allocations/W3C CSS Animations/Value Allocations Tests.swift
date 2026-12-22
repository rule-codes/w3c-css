#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Animations
    import W3C_CSS_Values

    private enum Sample {
        static let keyframes = W3C.CSS.Keyframes("a")
    }

    extension Allocations {
        @Test
        func `W3C.CSS.Keyframes is counted by hand`() {
            Self.record("W3C.CSS.Keyframes.keyframe(_: KeyframeSelector, _: KeyValuePairs<String, String>)", expected: 3) { Benchmark.consume(Sample.keyframes.keyframe(.from, ["color": "red"])) }
            Self.record("W3C.CSS.Keyframes.keyframe(_: [KeyframeSelector], _: KeyValuePairs<String, String>)", expected: 2) {
                Benchmark.consume(Sample.keyframes.keyframe([.from], ["color": "red"]))
            }
        }

        @Test
        func `W3C.CSS.OffsetPosition is counted by hand`() {
            Self.record("W3C.CSS.OffsetPosition.init(_:)", expected: 0) { Benchmark.consume(W3C.CSS.OffsetPosition(.keyword(.center))) }
        }
    }
#endif
