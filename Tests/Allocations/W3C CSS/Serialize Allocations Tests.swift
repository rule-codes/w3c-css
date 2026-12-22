#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing
    import W3C_CSS

    extension Allocations {
        @Test
        func `W3C.CSS.Declaration writes into its caller's buffer`() {
            let value = W3C.CSS.Declaration(name: "color", value: "red")
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("W3C.CSS.Declaration.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                W3C.CSS.Declaration.serialize(value, into: &buffer)
                Benchmark.consume(buffer)
            }
        }

        @Test
        func `W3C.CSS.Global writes into its caller's buffer`() {
            let value = W3C.CSS.Global.inherit
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("W3C.CSS.Global.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                W3C.CSS.Global.serialize(value, into: &buffer)
                Benchmark.consume(buffer)
            }
        }

        @Test
        func `W3C.CSS.Substitution writes into its caller's buffer`() {
            let value = W3C.CSS.Substitution("--a")
            var buffer: [Byte] = []
            buffer.reserveCapacity(256)
            Self.record("W3C.CSS.Substitution.serialize(_:into:)", expected: 0) {
                buffer.removeAll(keepingCapacity: true)
                W3C.CSS.Substitution.serialize(value, into: &buffer)
                Benchmark.consume(buffer)
            }
        }
    }
#endif
