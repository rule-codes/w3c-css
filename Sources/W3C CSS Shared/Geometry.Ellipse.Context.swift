import Formatter
public import Geometry

extension Geometry.Ellipse where Scalar == Double, Space == W3C.CSS.Space {
    public struct Context {
        let ellipse: Geometry<Double, W3C.CSS.Space>.Ellipse

        init(_ ellipse: Geometry<Double, W3C.CSS.Space>.Ellipse) {
            self.ellipse = ellipse
        }
    }
}

extension Geometry.Ellipse.Context {
    // swift-linter:disable:next raw concept
    // REASON: CSS text for the clip-path property (a basic shape such as `circle(...)`), not a file path.
    public var clipPath: String? {
        guard ellipse.semiaxes.major.underlying >= 0, ellipse.semiaxes.minor.underlying >= 0 else {
            return nil
        }
        return
            "ellipse(\(ellipse.semiaxes.major.formatted(Formatter.Number()))px \(ellipse.semiaxes.minor.formatted(Formatter.Number()))px at \(ellipse.center.x.formatted(Formatter.Number()))px \(ellipse.center.y.formatted(Formatter.Number()))px)"
    }
}
