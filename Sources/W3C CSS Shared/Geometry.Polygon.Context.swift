import Formatter
public import Geometry

extension Geometry.Polygon where Scalar == Double, Space == W3C.CSS.Space {
    public struct Context {
        let polygon: Geometry<Double, W3C.CSS.Space>.Polygon

        init(_ polygon: Geometry<Double, W3C.CSS.Space>.Polygon) {
            self.polygon = polygon
        }
    }
}

extension Geometry.Polygon.Context {
    // swift-linter:disable:next raw concept
    // REASON: CSS text for the clip-path property (a basic shape such as `circle(...)`), not a file path.
    public var clipPath: String {
        let pointsStr = polygon.vertices.map { vertex in
            "\(vertex.x.formatted(Formatter.Number()))px \(vertex.y.formatted(Formatter.Number()))px"
        }.joined(separator: ", ")
        return "polygon(\(pointsStr))"
    }
}
