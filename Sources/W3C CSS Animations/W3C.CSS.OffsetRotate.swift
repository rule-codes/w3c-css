public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum OffsetRotate: Property, AngleConvertible {

        case auto

        case angle(Angle)

        case autoAngle(Angle)

        case reverse

        case global(Global)
    }
}

extension W3C.CSS.OffsetRotate {
    public static let property: String = "offset-rotate"
}

extension W3C.CSS.OffsetRotate: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .angle(let angle):
            return angle.description

        case .autoAngle(let angle):
            return "auto \(angle.description)"

        case .reverse:
            return "reverse"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.OffsetRotate {

    public static func autoDeg(_ value: Double) -> Self {
        .autoAngle(.deg(value))
    }
}

extension W3C.CSS.OffsetRotate: ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral {

    public init(integerLiteral value: Int) {
        self = .angle(.deg(Double(value)))
    }

    public init(floatLiteral value: Double) {
        self = .angle(.deg(value))
    }
}
