public import W3C_CSS
public import W3C_CSSOM
public import W3C_CSS_Syntax

extension W3C.CSS.Rule {
    /// The `@keyframes` rule: a named animation and its keyframes, each made with `keyframe`.
    public static func keyframes(_ name: W3C.CSSOM.CustomIdent, _ keyframes: [W3C.CSS.Rule]) -> Self {
        .at(.init(W3C.CSS.Keyframes.identifier, name.description, .rules(keyframes)))
    }

    /// One keyframe of a `@keyframes` rule: where in the animation it holds, and what it declares there.
    public static func keyframe(_ selectors: [W3C.CSS.Keyframes.KeyframeSelector], _ declarations: [W3C.CSS.Declaration]) -> Self {
        .qualified(.init(W3C.CSS.Serialization.joined(selectors, separator: ", ", \.rawValue), declarations))
    }
}
