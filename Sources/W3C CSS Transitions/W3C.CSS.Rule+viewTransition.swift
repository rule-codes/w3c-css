public import W3C_CSS_Shared
public import W3C_CSS_Syntax

extension W3C.CSS.Rule {
    /// The `@view-transition` rule: whether a navigation between two documents is animated.
    public static func viewTransition(navigation: W3C.CSS.ViewTransition.NavigationType) -> Self {
        .at(.init(W3C.CSS.ViewTransition.identifier, "", .declarations([.init(name: "navigation", value: navigation.rawValue)])))
    }
}
