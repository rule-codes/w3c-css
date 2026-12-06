import Formatter
public import Geometry

extension W3C.CSS.Figure where Value == Geometry<Double, W3C.CSS.Space>.Polygon {
    // swift-linter:disable:next raw concept
    // REASON: CSS text for the clip-path property (a basic shape such as `circle(...)`), not a file path.
    public var clipPath: String {
        let pointsStr = W3C.CSS.Serialization.joined(value.vertices, separator: ", ") { vertex in
            "\(vertex.x.formatted(Formatter.Number()))px \(vertex.y.formatted(Formatter.Number()))px"
        }
        return "polygon(\(pointsStr))"
    }
}
