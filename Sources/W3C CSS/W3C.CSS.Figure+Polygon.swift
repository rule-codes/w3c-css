import Formatter
public import Geometry

extension W3C.CSS.Figure where Value == Geometry<Double, W3C.CSS.Space>.Polygon {
    public var clipPath: W3C.CSS.ClipShape {
        let pointsStr = W3C.CSS.Serialization.joined(value.vertices, separator: ", ") { vertex in
            "\(vertex.x.formatted(Formatter.Number()))px \(vertex.y.formatted(Formatter.Number()))px"
        }
        return W3C.CSS.ClipShape("polygon(\(pointsStr))")
    }
}
