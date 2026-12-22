public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ClipPath: Property {

        case none

        case url(W3C.CSSOM.Url)

        case circle(CircleShape)

        case ellipse(EllipseShape)

        case inset(InsetShape)

        case polygon(PolygonShape)

        case path(W3C.CSSOM.String)

        case custom(String)

        case global(Global)

        public init(_ value: String) {
            self = .custom(value)
        }
    }
}

extension W3C.CSS.ClipPath {
    public static let property: String = "clip-path"
}

extension W3C.CSS.CircleShape: CustomStringConvertible {
    public var description: String {
        guard let center else {
            return "circle(\(radius))"
        }
        return "circle(\(radius) at \(center.x) \(center.y))"
    }
}

extension W3C.CSS.EllipseShape: CustomStringConvertible {
    public var description: String {
        guard let center else {
            return "ellipse(\(radiusX) \(radiusY))"
        }
        return "ellipse(\(radiusX) \(radiusY) at \(center.x) \(center.y))"
    }
}

extension W3C.CSS.InsetShape: CustomStringConvertible {
    public var description: String {
        let insetPart = W3C.CSS.Serialization.function("inset") { text in
            text += top.description
            W3C.CSS.Serialization.append(right.description, to: &text)
            W3C.CSS.Serialization.append(bottom.description, to: &text)
            W3C.CSS.Serialization.append(left.description, to: &text)
        }
        guard let borderRadius else {
            return insetPart
        }
        return "\(insetPart) round \(borderRadius)"
    }
}

extension W3C.CSS.PolygonShape: CustomStringConvertible {
    public var description: String {
        let pointsString = W3C.CSS.Serialization.joined(points, separator: ", ") { "\($0.x) \($0.y)" }
        return "polygon(\(pointsString))"
    }
}

extension W3C.CSS.ClipPath: CustomStringConvertible {
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .url(let url):
            return url.description

        case .circle(let shape):
            return shape.description

        case .ellipse(let shape):
            return shape.description

        case .inset(let shape):
            return shape.description

        case .polygon(let shape):
            return shape.description

        case .path(let path):
            return "path(\(path))"

        case .custom(let value):
            return value

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ClipPath {

    public static func circle(_ radius: W3C.CSS.LengthPercentage) -> W3C.CSS.ClipPath {
        .circle(W3C.CSS.CircleShape(radius: radius))
    }

    public static func circle(radius: W3C.CSS.LengthPercentage) -> W3C.CSS.ClipPath {
        .circle(W3C.CSS.CircleShape(radius: radius))
    }

    public static func circle(
        _ radius: W3C.CSS.LengthPercentage,
        at center: W3C.CSS.Point
    ) -> W3C.CSS.ClipPath {
        .circle(W3C.CSS.CircleShape(radius: radius, center: center))
    }

    public static func ellipse(
        radiusX: W3C.CSS.LengthPercentage,
        radiusY: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.ClipPath {
        .ellipse(W3C.CSS.EllipseShape(radiusX: radiusX, radiusY: radiusY))
    }

    public static func ellipse(
        radiusX: W3C.CSS.LengthPercentage,
        radiusY: W3C.CSS.LengthPercentage,
        center: W3C.CSS.Point
    ) -> W3C.CSS.ClipPath {
        .ellipse(W3C.CSS.EllipseShape(radiusX: radiusX, radiusY: radiusY, center: center))
    }

    public static func inset(
        top: W3C.CSS.LengthPercentage,
        right: W3C.CSS.LengthPercentage,
        bottom: W3C.CSS.LengthPercentage,
        left: W3C.CSS.LengthPercentage,
        borderRadius: W3C.CSS.LengthPercentage? = nil
    ) -> W3C.CSS.ClipPath {
        .inset(
            W3C.CSS.InsetShape(
                top: top,
                right: right,
                bottom: bottom,
                left: left,
                borderRadius: borderRadius
            )
        )
    }

    public static func inset(
        all: W3C.CSS.LengthPercentage,
        borderRadius: W3C.CSS.LengthPercentage? = nil
    ) -> W3C.CSS.ClipPath {
        .inset(W3C.CSS.InsetShape(all: all, borderRadius: borderRadius))
    }

    public static func polygon(points: [W3C.CSS.Point]) -> W3C.CSS.ClipPath {
        .polygon(W3C.CSS.PolygonShape(points: points))
    }
}
