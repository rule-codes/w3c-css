public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum TextDecorationSkip: Property {

        case value(TextDecorationSkipValue)

        case values([TextDecorationSkipValue])

        case global(Global)
    }
}

extension W3C.CSS.TextDecorationSkip {
    public static let property: String = "text-decoration-skip"
}

extension W3C.CSS.TextDecorationSkip: CustomStringConvertible {
    public var description: String {
        switch self {
        case .value(let value):
            return value.description

        case .values(let values):
            return values.map { $0.description }.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }
}
