public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PaddingInline: Property {

        case uniform(LengthPercentage)

        case separate(LengthPercentage, LengthPercentage)

        case global(Global)
    }
}

extension W3C.CSS.PaddingInline: CustomStringConvertible {

    public var description: String {
        switch self {
        case .uniform(let value):
            return value.description

        case .separate(let start, let end):
            return "\(start) \(end)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.PaddingInline {
    public static let property: String = "padding-inline"

    public static func separate(start: W3C.CSS.LengthPercentage, end: W3C.CSS.LengthPercentage) -> W3C.CSS.PaddingInline {
        .separate(start, end)
    }

    public static func px(_ start: Double, _ end: Double? = nil) -> W3C.CSS.PaddingInline {
        if let end {
            return .separate(.px(start), .px(end))
        }
        return .uniform(.px(start))
    }

    public static func em(_ start: Double, _ end: Double? = nil) -> W3C.CSS.PaddingInline {
        if let end {
            return .separate(.em(start), .em(end))
        }
        return .uniform(.em(start))
    }

    public static func percentage(_ start: W3C.CSS.Percentage, _ end: W3C.CSS.Percentage? = nil) -> W3C.CSS.PaddingInline {
        if let end {
            return .separate(.percentage(start), .percentage(end))
        }
        return .uniform(.percentage(start))
    }

    public static let zero: W3C.CSS.PaddingInline = .uniform(.px(0))
}

extension W3C.CSS.PaddingInline: ExpressibleByIntegerLiteral {

    public init(integerLiteral value: Int) {
        self = .uniform(.px(Double(value)))
    }
}

extension W3C.CSS.PaddingInline: ExpressibleByFloatLiteral {

    public init(floatLiteral value: Double) {
        self = .uniform(.px(value))
    }
}
