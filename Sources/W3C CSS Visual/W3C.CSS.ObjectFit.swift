public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ObjectFit: Property {

        case keyword(Keyword)

        case global(Global)
    }
}

extension W3C.CSS.ObjectFit {
    public static let property: String = "object-fit"

}

extension W3C.CSS.ObjectFit.Keyword {
    public var description: String {
        switch self {
        case .contain: return "contain"
        case .cover: return "cover"
        case .fill: return "fill"
        case .none: return "none"
        case .scaleDown: return "scale-down"
        }
    }
}

extension W3C.CSS.ObjectFit: CustomStringConvertible {

    public var description: String {
        switch self {
        case .keyword(let keyword):
            return keyword.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ObjectFit {

    public static let contain: W3C.CSS.ObjectFit = .keyword(.contain)

    public static let cover: W3C.CSS.ObjectFit = .keyword(.cover)

    public static let fill: W3C.CSS.ObjectFit = .keyword(.fill)

    public static let none: W3C.CSS.ObjectFit = .keyword(.none)

    public static let scaleDown: W3C.CSS.ObjectFit = .keyword(.scaleDown)
}
