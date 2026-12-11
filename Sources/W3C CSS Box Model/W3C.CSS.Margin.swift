public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Margin: Property, LengthPercentageConvertible {
        case auto

        case all(LengthPercentage)

        case verticalHorizontal(LengthPercentage, LengthPercentage)

        case topHorizontalBottom(
            MarginTop,
            LengthPercentage,
            MarginBottom
        )

        case sides(
            MarginTop,
            MarginRight,
            MarginBottom,
            MarginLeft
        )

        case global(Global)
    }
}

extension W3C.CSS.Margin {
    public static let property: String = "margin"

    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Margin {
        .all(value)
    }
}

extension W3C.CSS.Margin {

    public var description: String {
        switch self {
        case .auto: return "auto"

        case .all(let value):
            return value.description

        case .verticalHorizontal(let vertical, let horizontal):
            return "\(vertical) \(horizontal)"

        case .topHorizontalBottom(let top, let horizontal, let bottom):
            return "\(top) \(horizontal) \(bottom)"

        case .sides(let top, let right, let bottom, let left):
            return "\(top) \(right) \(bottom) \(left)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Margin {

    public static func sides(vertical: W3C.CSS.LengthPercentage, horizontal: W3C.CSS.LengthPercentage) -> W3C.CSS.Margin {
        .verticalHorizontal(vertical, horizontal)
    }

    public static func sides(
        top: W3C.CSS.MarginTop? = nil,
        right: W3C.CSS.MarginRight? = nil,
        bottom: W3C.CSS.MarginBottom? = nil,
        left: W3C.CSS.MarginLeft? = nil
    ) -> W3C.CSS.Margin {
        .sides(top ?? .zero, right ?? .zero, bottom ?? .zero, left ?? .zero)
    }

    public static func sides(
        vertical: W3C.CSS.LengthPercentage? = nil,
        horizontal: W3C.CSS.LengthPercentage? = nil
    ) -> W3C.CSS.Margin {
        .verticalHorizontal(vertical ?? .zero, horizontal ?? .zero)
    }

    public static let zero: W3C.CSS.Margin = .all(.px(0))
}

extension W3C.CSS.Margin: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .all(.px(Double(value)))
    }
}

extension W3C.CSS.Margin: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .all(.px(value))
    }
}
