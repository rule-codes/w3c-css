public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.Rule.Property {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum SyntaxType: String, Hashable, Sendable {

        case universal = "*"

        case color = "<color>"

        case length = "<length>"

        case percentage = "<percentage>"

        case lengthPercentage = "<length-percentage>"

        case number = "<number>"

        case integer = "<integer>"

        case angle = "<angle>"

        case time = "<time>"

        case resolution = "<resolution>"

        case transformFunction = "<transform-function>"

        case customIdent = "<custom-ident>"

        case image = "<image>"

        case url = "<url>"

        case gradient = "<gradient>"
    }
}

extension W3C.CSS.Rule.Property.SyntaxType {

    public static func oneOrMore(_ type: W3C.CSS.Rule.Property.SyntaxType) -> String {
        "\(type.rawValue)+"
    }

    public static func zeroOrMore(_ type: W3C.CSS.Rule.Property.SyntaxType) -> String {
        "\(type.rawValue)*"
    }

    public static func list(_ type: W3C.CSS.Rule.Property.SyntaxType) -> String {
        "\(type.rawValue)#"
    }

    public static func either(_ type1: W3C.CSS.Rule.Property.SyntaxType, _ type2: W3C.CSS.Rule.Property.SyntaxType) -> String {
        "\(type1.rawValue) | \(type2.rawValue)"
    }

    public static func any(_ types: W3C.CSS.Rule.Property.SyntaxType...) -> String {
        let typeList = W3C.CSS.Serialization.joined(types, separator: " | ") { syntaxType in syntaxType.rawValue }
        return "[ \(typeList) ]+"
    }
}
