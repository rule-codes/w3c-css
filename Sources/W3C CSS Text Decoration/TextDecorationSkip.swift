public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum TextDecorationSkipValue: Sendable, Hashable, CustomStringConvertible {

        case none

        case auto

        case objects

        case spaces

        case leadingSpaces

        case trailingSpaces

        case edges

        case boxDecoration
    }
}

extension W3C.CSS.TextDecorationSkipValue {
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .auto:
            return "auto"

        case .objects:
            return "objects"

        case .spaces:
            return "spaces"

        case .leadingSpaces:
            return "leading-spaces"

        case .trailingSpaces:
            return "trailing-spaces"

        case .edges:
            return "edges"

        case .boxDecoration:
            return "box-decoration"
        }
    }
}
