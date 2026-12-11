public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TextIndent: Property {

        case indent(value: LengthPercentage, keywords: Keywords)

        case global(Global)

        public init(value: LengthPercentage, _ keywords: Keywords = []) {
            self = .indent(value: value, keywords: keywords)
        }
    }
}

extension W3C.CSS.TextIndent {
    public static let property: String = "text-indent"
    public var description: String {
        switch self {
        case .indent(let value, let keywords):
            var result = value.description

            if keywords.contains(.hanging) {
                result += " hanging"
            }

            if keywords.contains(.eachLine) {
                result += " each-line"
            }

            return result

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextIndent {

    public static var zero: W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: .px(0))
    }

    public static func em(_ value: Double, _ keywords: Keywords = []) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: .em(value), keywords)
    }

    public static func px(_ value: Double, _ keywords: Keywords = []) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: .px(value), keywords)
    }

    public static func percentage(_ value: W3C.CSS.Percentage, _ keywords: Keywords = []) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: .percentage(value), keywords)
    }

    public static func hanging(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: value, .hanging)
    }

    public static func eachLine(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: value, .eachLine)
    }
}
