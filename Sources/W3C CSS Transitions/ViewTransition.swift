public import W3C_CSS_Shared
public import W3C_CSS_Syntax
import W3C_CSS_Values

/// The `@view-transition` rule (CSS View Transitions Level 2, section 3.1) and its descriptors.
public struct ViewTransition: DescriptorRule {
    public var descriptors: [Declaration] = []

    public init() {}
}

extension ViewTransition {
    public static let identifier: String = "view-transition"

    public var prelude: String { "" }

    public func navigation(_ value: NavigationType) -> ViewTransition {
        setting("navigation", value.rawValue)
    }
}

extension ViewTransition {

    public static let auto = ViewTransition().navigation(.auto)

    public static let none = ViewTransition().navigation(.none)
}
