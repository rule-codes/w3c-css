public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontStretch: Property, PercentageConvertible {

        case keyword(Keyword)

        case percentage(Percentage)

        case global(Global)
    }
}

extension W3C.CSS.FontStretch {
    public static let property: String = "font-stretch"

}

extension W3C.CSS.FontStretch.Keyword {

    public var percentage: W3C.CSS.Percentage {
        switch self {
        case .ultraCondensed: return 50
        case .extraCondensed: return 62.5
        case .condensed: return 75
        case .semiCondensed: return 87.5
        case .normal: return 100
        case .semiExpanded: return 112.5
        case .expanded: return 125
        case .extraExpanded: return 150
        case .ultraExpanded: return 200
        }
    }
}

extension W3C.CSS.FontStretch {

    public static let ultraCondensed: W3C.CSS.FontStretch = .keyword(.ultraCondensed)
    public static let extraCondensed: W3C.CSS.FontStretch = .keyword(.extraCondensed)
    public static let condensed: W3C.CSS.FontStretch = .keyword(.condensed)
    public static let semiCondensed: W3C.CSS.FontStretch = .keyword(.semiCondensed)
    public static let normal: W3C.CSS.FontStretch = .keyword(.normal)
    public static let semiExpanded: W3C.CSS.FontStretch = .keyword(.semiExpanded)
    public static let expanded: W3C.CSS.FontStretch = .keyword(.expanded)
    public static let extraExpanded: W3C.CSS.FontStretch = .keyword(.extraExpanded)
    public static let ultraExpanded: W3C.CSS.FontStretch = .keyword(.ultraExpanded)

    public var description: String {
        switch self {
        case .keyword(let keyword):
            return keyword.rawValue

        case .percentage(.literal(let value)):
            return W3C.CSS.Percentage(Swift.max(50, Swift.min(200, value))).description

        case .percentage(let percentage):
            return percentage.description

        case .global(let value):
            return value.description
        }
    }
}
