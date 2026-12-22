#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Geometry
    import Testing
    import W3C_CSS

    private struct Baseline: W3C.CSS.BaselinePositionConvertible {
        let position: W3C.CSS.BaselinePosition

        static func baseline(_ position: W3C.CSS.BaselinePosition) -> Self { Self(position: position) }
    }

    private enum Sample {
        static let circle = Geometry<Double, W3C.CSS.Space>.Circle(center: .init(x: 0, y: 0), radius: 10)
        static let ellipse = Geometry<Double, W3C.CSS.Space>.Ellipse(.init(center: .init(x: 0, y: 0), radius: 10))
        static let path = Geometry<Double, W3C.CSS.Space>.Path(subpaths: [.init(start: .init(x: 0, y: 0), segments: [])])
        static let rectangle = Geometry<Double, W3C.CSS.Space>.Rectangle(llx: 0, lly: 0, urx: 10, ury: 10)
    }

    extension Allocations {
        @Test
        func `W3C.CSS.BaselinePositionConvertible is counted by hand`() {
            Self.record("W3C.CSS.BaselinePositionConvertible.baseline", expected: 0) { Benchmark.consume(Baseline.baseline as Baseline) }
        }

        @Test
        func `Geometry.Path is counted by hand`() {
            Self.record("Geometry.Path.css", expected: 0) { Benchmark.consume(Sample.path.css) }
        }

        @Test
        func `Geometry<Double, W3C.CSS.Space>.Circle is counted by hand`() {
            Self.record("Geometry<Double, W3C.CSS.Space>.Circle.css", expected: 0) { Benchmark.consume(Sample.circle.css) }
        }

        @Test
        func `Geometry<Double, W3C.CSS.Space>.Ellipse is counted by hand`() {
            Self.record("Geometry<Double, W3C.CSS.Space>.Ellipse.css", expected: 0) { Benchmark.consume(Sample.ellipse.css) }
        }

        @Test
        func `Geometry<Double, W3C.CSS.Space>.Polygon is counted by hand`() throws {
            let polygon = try Geometry<Double, W3C.CSS.Space>.Polygon(vertices: [.init(x: 0, y: 0), .init(x: 10, y: 0), .init(x: 0, y: 10)])
            Self.record("Geometry<Double, W3C.CSS.Space>.Polygon.css", expected: 0) { Benchmark.consume(polygon.css) }
        }

        @Test
        func `W3C.CSS.Figure is counted by hand`() throws {
            let polygon = try Geometry<Double, W3C.CSS.Space>.Polygon(vertices: [.init(x: 0, y: 0), .init(x: 10, y: 0), .init(x: 0, y: 10)])
            Self.record("W3C.CSS.Figure.clipPath where Value == Geometry<Double, W3C.CSS.Space>.Circle", expected: 1) { Benchmark.consume(Sample.circle.css.clipPath) }
            Self.record("W3C.CSS.Figure.clipPath where Value == Geometry<Double, W3C.CSS.Space>.Ellipse", expected: 1) { Benchmark.consume(Sample.ellipse.css.clipPath) }
            Self.record("W3C.CSS.Figure.clipPath where Value == Geometry<Double, W3C.CSS.Space>.Path", expected: 0) { Benchmark.consume(Sample.path.css.clipPath) }
            Self.record("W3C.CSS.Figure.clipPath where Value == Geometry<Double, W3C.CSS.Space>.Polygon", expected: 1) { Benchmark.consume(polygon.css.clipPath) }
            Self.record("W3C.CSS.Figure.inset(referenceWidth:referenceHeight:)", expected: 1) { Benchmark.consume(Sample.rectangle.css.inset(referenceWidth: 20, referenceHeight: 20)) }
            Self.record("W3C.CSS.Figure.xywh", expected: 1) { Benchmark.consume(Sample.rectangle.css.xywh) }
        }
    }
#endif
