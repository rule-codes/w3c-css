public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MarginInline: Property {

        case single(Margin)

        case double(Margin, Margin)

        case global(Global)

    }
}

extension W3C.CSS.MarginInline {
    public static let property: String = "margin-inline"

    public static var auto: W3C.CSS.MarginInline {
        .single(.auto)
    }

    public static func percentage(_ start: W3C.CSS.Percentage, _ end: W3C.CSS.Percentage) -> W3C.CSS.MarginInline {
        .double(.percentage(start), .percentage(end))
    }
}

extension W3C.CSS.MarginInline: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.MarginInline {
        .single(.length(length))
    }
}

extension W3C.CSS.MarginInline: W3C.CSS.PercentageConvertible {
    public static func percentage(_ length: W3C.CSS.Percentage) -> W3C.CSS.MarginInline {
        .single(.percentage(length))
    }
}

extension W3C.CSS.MarginInline: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let margin):
            return margin.description

        case .double(let start, let end):
            return "\(start) \(end)"

        case .global(let global):
            return global.description
        }
    }
}
