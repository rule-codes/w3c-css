import Formatter
public import Geometry

extension W3C.CSS.Figure where Value == Geometry<Double, W3C.CSS.Space>.Ellipse {
    // swift-linter:disable:next raw concept
    // REASON: CSS text for the clip-path property (a basic shape such as `circle(...)`), not a file path.
    public var clipPath: String? {
        guard value.semiaxes.major.underlying >= 0, value.semiaxes.minor.underlying >= 0 else {
            return nil
        }
        return
            "ellipse(\(value.semiaxes.major.formatted(Formatter.Number()))px \(value.semiaxes.minor.formatted(Formatter.Number()))px at \(value.center.x.formatted(Formatter.Number()))px \(value.center.y.formatted(Formatter.Number()))px)"
    }
}
