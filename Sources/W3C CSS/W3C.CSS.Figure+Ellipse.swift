import Formatter
public import Geometry

extension W3C.CSS.Figure where Value == Geometry<Double, W3C.CSS.Space>.Ellipse {
    public var clipPath: W3C.CSS.ClipShape? {
        guard value.semiaxes.major.value >= 0, value.semiaxes.minor.value >= 0 else {
            return nil
        }
        return W3C.CSS.ClipShape(
            W3C.CSS.Serialization.function("ellipse") { text in
                text += value.semiaxes.major.value.formatted(Formatter.Number())
                text += "px "
                text += value.semiaxes.minor.value.formatted(Formatter.Number())
                text += "px at "
                text += value.center.x.formatted(Formatter.Number())
                text += "px "
                text += value.center.y.formatted(Formatter.Number())
                text += "px"
            }
        )
    }
}
