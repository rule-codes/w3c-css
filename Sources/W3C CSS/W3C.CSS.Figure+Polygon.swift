import Formatter
public import Geometry

extension W3C.CSS.Figure where Value == Geometry<Double, W3C.CSS.Space>.Polygon {
    public var clipPath: W3C.CSS.ClipShape {
        W3C.CSS.ClipShape(
            W3C.CSS.Serialization.function("polygon") { text in
                var separator = ""
                for vertex in value.vertices {
                    text += separator
                    text += vertex.x.formatted(Formatter.Number())
                    text += "px "
                    text += vertex.y.formatted(Formatter.Number())
                    text += "px"
                    separator = ", "
                }
            }
        )
    }
}
