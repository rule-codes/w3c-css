public import W3C_CSS

extension W3C.CSS {
    @frozen public enum D: Property {

        case none

        case path(String)

        case global(Global)
    }
}

extension W3C.CSS.D {
    public static let property: String = "d"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .path(let pathData):
            return "path(\(W3C.CSSOM.String(pathData)))"

        case .global(let value):
            return value.description
        }
    }
}
