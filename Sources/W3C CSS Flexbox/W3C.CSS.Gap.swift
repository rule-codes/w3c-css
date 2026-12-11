public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Gap: Property {

        case single(GapValue)

        case double(GapValue, GapValue)

        case global(Global)
    }
}

extension W3C.CSS.Gap {
    public static let property: String = "gap"
}

extension W3C.CSS.Gap: W3C.CSS.LengthConvertible {

    public static func length(_ value: W3C.CSS.Length) -> W3C.CSS.Gap {
        .single(.length(value))
    }
}

extension W3C.CSS.Gap: W3C.CSS.PercentageConvertible {

    public static func percentage(_ value: W3C.CSS.Percentage) -> W3C.CSS.Gap {
        .single(.percentage(value))
    }
}

extension W3C.CSS.Gap {

    public static func percentage(_ rowGap: W3C.CSS.Percentage, _ columnGap: W3C.CSS.Percentage) -> W3C.CSS.Gap {
        .double(.percentage(rowGap), .percentage(columnGap))
    }
}

extension W3C.CSS.GapValue: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .length(let value):
            return value.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}

extension W3C.CSS.Gap: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let gap):
            return gap.description

        case .double(let rowGap, let columnGap):
            return "\(rowGap) \(columnGap)"

        case .global(let global):
            return global.description
        }
    }
}
