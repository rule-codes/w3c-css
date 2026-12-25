#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSS
    import W3C_CSS_Transforms
    import W3C_CSS_Values

    extension Allocations {
        @Test
        func `the sum of two functions allocates the list it holds`() {
            let scale = W3C.CSS.Transform.function(.scale(Int(2)))
            Self.record("W3C.CSS.Transform.+(_:_:)", expected: 1) { Benchmark.consume(scale + scale) }
        }

        @Test
        func `W3C.CSS.TransformFunction is counted by hand`() {
            Self.record(
                "W3C.CSS.TransformFunction.matrix(a: some BinaryInteger, b: some BinaryInteger, "
                    + "c: some BinaryInteger, d: some BinaryInteger, tx: some BinaryInteger, ty: some BinaryInteger)",
                expected: 0
            ) {
                Benchmark.consume(W3C.CSS.TransformFunction.matrix(a: Int(1), b: Int(0), c: Int(0), d: Int(1), tx: Int(0), ty: Int(0)))
            }
            Self.record("W3C.CSS.TransformFunction.rotate3d(x: some BinaryInteger, y: some BinaryInteger, z: some BinaryInteger, angle: W3C.CSS.Angle)", expected: 0) {
                Benchmark.consume(W3C.CSS.TransformFunction.rotate3d(x: Int(1), y: Int(0), z: Int(0), angle: .deg(1)))
            }
            Self.record("W3C.CSS.TransformFunction.scale(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.TransformFunction.scale(Int(2))) }
            Self.record("W3C.CSS.TransformFunction.scale3d(sx: some BinaryInteger, sy: some BinaryInteger, sz: some BinaryInteger)", expected: 0) {
                Benchmark.consume(W3C.CSS.TransformFunction.scale3d(sx: Int(1), sy: Int(2), sz: Int(3)))
            }
            Self.record("W3C.CSS.TransformFunction.scaleX(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.TransformFunction.scaleX(Int(2))) }
            Self.record("W3C.CSS.TransformFunction.scaleY(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.TransformFunction.scaleY(Int(2))) }
            Self.record("W3C.CSS.TransformFunction.scaleZ(_: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.TransformFunction.scaleZ(Int(2))) }
            Self.record("W3C.CSS.TransformFunction.translate(_: some BinaryInteger, _: some BinaryInteger)", expected: 0) { Benchmark.consume(W3C.CSS.TransformFunction.translate(Int(1), Int(2))) }
        }
    }
#endif
