public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum InsetBlock: Property, LengthPercentageConvertible {

        case auto

        case sides(start: LengthPercentage, end: LengthPercentage)

        case global(Global)

        public init(
            start: LengthPercentage,
            end: LengthPercentage
        ) {
            self = .sides(start: start, end: end)
        }
    }
}

extension W3C.CSS.InsetBlock {
    public static let property: String = "inset-block"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .sides(let start, let end):
            return "\(start) \(end)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.InsetBlock {

    public static func same(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.InsetBlock {
        .init(start: value, end: value)
    }

    public static func lengthPercentage(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.InsetBlock {
        .init(start: value, end: value)
    }
}
