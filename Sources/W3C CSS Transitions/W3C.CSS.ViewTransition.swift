public import W3C_CSS_Shared
public import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS {
    /// The `@view-transition` rule (CSS View Transitions Level 2, section 3.1) and its descriptors.
    public struct ViewTransition: DescriptorRule {
        public var descriptors: [Declaration] = []

        public init() {}
    }
}

extension W3C.CSS.ViewTransition {
    public static let identifier: String = "view-transition"

    public var prelude: String { "" }

    public func navigation(_ value: NavigationType) -> W3C.CSS.ViewTransition {
        setting("navigation", value.rawValue)
    }
}

extension W3C.CSS.ViewTransition {

    public static let auto = W3C.CSS.ViewTransition().navigation(.auto)

    public static let none = W3C.CSS.ViewTransition().navigation(.none)
}
