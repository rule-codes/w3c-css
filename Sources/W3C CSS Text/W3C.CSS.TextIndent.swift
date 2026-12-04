public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum TextIndent: Property {

        case indent(value: LengthPercentage, eachLine: Bool, hanging: Bool)

        case global(Global)

        public init(value: LengthPercentage, eachLine: Bool = false, hanging: Bool = false) {
            self = .indent(value: value, eachLine: eachLine, hanging: hanging)
        }
    }
}

extension W3C.CSS.TextIndent {
    public static let property: String = "text-indent"
    public var description: String {
        switch self {
        case .indent(let value, let eachLine, let hanging):
            var result = value.description

            if hanging {
                result += " hanging"
            }

            if eachLine {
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

    public static func em(
        _ value: Double,
        eachLine: Bool = false,
        hanging: Bool = false
    ) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: .em(value), eachLine: eachLine, hanging: hanging)
    }

    public static func px(
        _ value: Double,
        eachLine: Bool = false,
        hanging: Bool = false
    ) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: .px(value), eachLine: eachLine, hanging: hanging)
    }

    public static func percentage(
        _ value: W3C.CSS.Percentage,
        eachLine: Bool = false,
        hanging: Bool = false
    ) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: .percentage(value), eachLine: eachLine, hanging: hanging)
    }

    public static func hanging(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: value, hanging: true)
    }

    public static func eachLine(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.TextIndent {
        W3C.CSS.TextIndent(value: value, eachLine: true)
    }
}
