public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Rule.Property {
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
