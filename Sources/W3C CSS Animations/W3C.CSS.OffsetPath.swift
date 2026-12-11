public import W3C_CSS
import W3C_CSS_Masking
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OffsetPath: Property {

        case none

        case url(W3C.CSSOM.Url)

        case ray(angle: Angle, size: RaySize? = nil, contain: Bool = false, position: Position? = nil)

        case shape(BasicShape)

        case coordBox(CoordBox)

        case coordBoxShape(CoordBox, BasicShape)

        case global(Global)
    }
}

extension W3C.CSS.OffsetPath {
    public static let property: String = "offset-path"
}

extension W3C.CSS.OffsetPath {
}

extension W3C.CSS.OffsetPath {

    public static func path(_ pathData: String, fillRule: W3C.CSS.BasicShape.FillRule? = nil) -> Self {
        .shape(.path(fillRule: fillRule, pathData: pathData))
    }

    public static func circle(
        _ radius: W3C.CSS.LengthPercentage? = nil,
        at position: W3C.CSS.Position? = nil
    ) -> Self {
        let shapeRadius = radius.map { W3C.CSS.BasicShape.ShapeRadius.lengthPercentage($0) }
        return .shape(.circle(radius: shapeRadius, at: position))
    }

    public static func ellipse(
        radiusX: W3C.CSS.LengthPercentage? = nil,
        radiusY: W3C.CSS.LengthPercentage? = nil,
        at position: W3C.CSS.Position? = nil
    ) -> Self {
        let rx = radiusX.map { W3C.CSS.BasicShape.ShapeRadius.lengthPercentage($0) }
        let ry = radiusY.map { W3C.CSS.BasicShape.ShapeRadius.lengthPercentage($0) }
        return .shape(.ellipse(radiusX: rx, radiusY: ry, at: position))
    }

    public static func polygon(
        fillRule: W3C.CSS.BasicShape.FillRule? = nil,
        points: [(W3C.CSS.LengthPercentage, W3C.CSS.LengthPercentage)]
    ) -> Self {
        let polygonPoints = points.map { W3C.CSS.BasicShape.PolygonPoint($0.0, $0.1) }
        return .shape(.polygon(fillRule: fillRule, points: polygonPoints))
    }

    public static func inset(
        top: W3C.CSS.LengthPercentage,
        right: W3C.CSS.LengthPercentage,
        bottom: W3C.CSS.LengthPercentage,
        left: W3C.CSS.LengthPercentage,
        borderRadius: String? = nil
    ) -> Self {
        .shape(
            .inset(top: top, right: right, bottom: bottom, left: left, borderRadius: borderRadius)
        )
    }
}

extension W3C.CSS.OffsetPath: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .url(let url):
            return url.description

        case .ray(let angle, let size, let contain, let position):
            var result = "ray(\(angle)"
            if let s = size {
                result += " \(s.description)"
            }
            if contain {
                result += " contain"
            }
            if let p = position {
                result += " at \(p)"
            }
            result += ")"
            return result

        case .shape(let shape):
            return shape.description

        case .coordBox(let box):
            return box.description

        case .coordBoxShape(let box, let shape):
            return "\(box.description) \(shape.description)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.OffsetPath.RaySize: CustomStringConvertible {

    public var description: String {
        switch self {
        case .closestSide:
            return "closest-side"

        case .closestCorner:
            return "closest-corner"

        case .farthestSide:
            return "farthest-side"

        case .farthestCorner:
            return "farthest-corner"

        case .sides:
            return "sides"
        }
    }
}

extension W3C.CSS.OffsetPath.CoordBox: CustomStringConvertible {

    public var description: String {
        switch self {
        case .borderBox:
            return "border-box"

        case .paddingBox:
            return "padding-box"

        case .contentBox:
            return "content-box"

        case .fillBox:
            return "fill-box"

        case .strokeBox:
            return "stroke-box"

        case .viewBox:
            return "view-box"
        }
    }
}
