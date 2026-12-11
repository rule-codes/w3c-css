public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum WillChange: Property {

        case auto

        case scrollPosition

        case contents

        case properties([Declaration.Name])

        case global(Global)
    }
}

extension W3C.CSS.WillChange {
    public static let property: String = "will-change"

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .scrollPosition:
            return "scroll-position"

        case .contents:
            return "contents"

        case .properties(let props):
            return W3C.CSS.Serialization.joined(props, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}
