public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderRadius: Property {

        case values(Values)

        case global(Global)
    }
}

extension W3C.CSS.BorderRadius {
    public static let property: String = "border-radius"

    public init(radius: W3C.CSS.LengthPercentage) {
        self = .values(Values(radius))
    }

    public init(_ horizontal: [W3C.CSS.LengthPercentage], _ vertical: [W3C.CSS.LengthPercentage]? = nil) {
        if let vertical, !vertical.isEmpty {
            self = .values(Values(horizontal: horizontal, vertical: vertical))
        } else {
            switch horizontal.count {
            case 0:
                self = .values(Values(.px(0)))

            case 1:
                self = .values(Values(horizontal[0]))

            case 2:
                self = .values(Values(horizontal[0], horizontal[1]))

            case 3:
                self = .values(Values(horizontal[0], horizontal[1], horizontal[2]))

            case 4:
                self = .values(Values(horizontal[0], horizontal[1], horizontal[2], horizontal[3]))

            default:

                self = .values(Values(horizontal[0], horizontal[1], horizontal[2], horizontal[3]))
            }
        }
    }

}

extension W3C.CSS.BorderRadius: W3C.CSS.LengthPercentageConvertible {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.BorderRadius {
        .values(.init(value))
    }
}

extension W3C.CSS.BorderRadius: CustomStringConvertible {

    public var description: String {
        switch self {
        case .values(let values):
            return values.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BorderRadius {

    public static func elliptical(
        _ horizontal: W3C.CSS.LengthPercentage,
        _ vertical: W3C.CSS.LengthPercentage
    ) -> W3C.CSS.BorderRadius {
        .values(Values(horizontal: horizontal, vertical: vertical))
    }

    public static func uniform(_ radius: W3C.CSS.LengthPercentage) -> W3C.CSS.BorderRadius {
        .values(Values(radius))
    }
}
