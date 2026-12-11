import Formatter
public import Geometry

extension W3C.CSS.Figure where Value == Geometry<Double, W3C.CSS.Space>.Circle {
    // swift-linter:disable:next raw concept
    // REASON: CSS text for the clip-path property (a basic shape such as `circle(...)`), not a file path.
    public var clipPath: String? {
        guard value.radius.value >= 0 else { return nil }
        return
            "circle(\(value.radius.value.formatted(Formatter.Number()))px at \(value.center.x.formatted(Formatter.Number()))px \(value.center.y.formatted(Formatter.Number()))px)"
    }
}
