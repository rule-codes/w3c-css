public import W3C_CSS_Selectors
public import W3C_CSS_Shared

extension W3C.CSS.Rule {
    /// The `@scope` rule's prelude (CSS Cascading Level 6, section 2.2): its roots and its limits.
    /// The rules it holds are given with `W3C.CSS.Rule.At(_:_:)`.
    public struct Scope: W3C.CSS.AtRule {
        public var roots: W3C.CSS.Selector.List?
        public var limits: W3C.CSS.Selector.List?

        public init(_ roots: W3C.CSS.Selector.List? = nil, to limits: W3C.CSS.Selector.List? = nil) {
            self.roots = roots
            self.limits = limits
        }
    }
}

extension W3C.CSS.Rule.Scope {
    public static let identifier: String = "scope"

    public var prelude: String {
        var parts: [String] = []
        if let roots { parts.append("(\(roots))") }
        if let limits { parts.append("to (\(limits))") }
        return parts.joined(separator: " ")
    }

    public static func root(_ selector: W3C.CSS.Selector) -> W3C.CSS.Rule.Scope {
        Self([selector])
    }

    public static func roots(_ selectors: [W3C.CSS.Selector]) -> W3C.CSS.Rule.Scope {
        Self(W3C.CSS.Selector.List(selectors))
    }

    /// A scope rooted at the parent of the style rule it is nested in.
    public static let inline = W3C.CSS.Rule.Scope()

    public func limit(_ selector: W3C.CSS.Selector) -> W3C.CSS.Rule.Scope {
        Self(roots, to: [selector])
    }
}
