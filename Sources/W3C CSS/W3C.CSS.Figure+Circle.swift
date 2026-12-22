import Formatter
public import Geometry

extension W3C.CSS.Figure where Value == Geometry<Double, W3C.CSS.Space>.Circle {
    public var clipPath: W3C.CSS.ClipShape? {
        guard value.radius.value >= 0 else { return nil }
        return W3C.CSS.ClipShape(
            W3C.CSS.Serialization.function("circle") { text in
                text += value.radius.value.formatted(Formatter.Number())
                text += "px at "
                text += value.center.x.formatted(Formatter.Number())
                text += "px "
                text += value.center.y.formatted(Formatter.Number())
                text += "px"
            }
        )
    }
}
