public import W3C_CSS_Shared

extension W3C.CSS {
    /// The `all` shorthand, which takes the CSS-wide keywords only (CSS Cascading Level 4, section 3.2).
    public enum All: Property {

        case global(Global)
    }
}

extension W3C.CSS.All {

    public static let property: String = "all"

    public static let unset: W3C.CSS.All = .global(.unset)

    public static let initial: W3C.CSS.All = .global(.initial)

    public static let inherit: W3C.CSS.All = .global(.inherit)

    public static let revert: W3C.CSS.All = .global(.revert)
}

extension W3C.CSS.All: CustomStringConvertible {

    public var description: String {
        switch self {
        case .global(let global):
            return global.description
        }
    }
}
