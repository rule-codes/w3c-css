public import W3C_CSS_Shared

extension W3C.CSS {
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
            return props.map(\.description).joined(separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}
