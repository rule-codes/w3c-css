import Formatter
public import Geometry

extension W3C.CSS.Figure where Value == Geometry<Double, W3C.CSS.Space>.Circle {
    public var clipPath: W3C.CSS.ClipShape? {
        guard value.radius.value >= 0 else { return nil }
        return W3C.CSS.ClipShape(
            "circle(\(value.radius.value.formatted(Formatter.Number()))px at \(value.center.x.formatted(Formatter.Number()))px \(value.center.y.formatted(Formatter.Number()))px)"
        )
    }
}
