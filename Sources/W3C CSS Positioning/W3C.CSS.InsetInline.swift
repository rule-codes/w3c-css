public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum InsetInline: Property, LengthPercentageConvertible {

        case auto

        case same(LengthPercentage)

        case sides(start: LengthPercentage, end: LengthPercentage?)

        case global(Global)
    }
}

extension W3C.CSS.InsetInline {
    public static let property: String = "inset-inline"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .same(let value):
            return value.description

        case .sides(let start, let end):
            if start == end {
                return start.description
            } else {
                switch end {
                case .some(let end):
                    return "\(start.description) \(end.description)"

                case .none:
                    return start.description
                }
            }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.InsetInline.Value {
    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .lengthPercentage(let lengthPercentage):
            return lengthPercentage.description
        }
    }
}

extension W3C.CSS.InsetInline {
    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.InsetInline {
        .same(value)
    }

    public init(start: W3C.CSS.LengthPercentage, end: W3C.CSS.LengthPercentage) {
        self = .sides(start: start, end: end)
    }

}
