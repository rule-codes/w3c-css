public import W3C_CSS
public import W3C_CSSOM
public import W3C_CSS_Syntax

extension W3C.CSS.Rule {
    public static func keyframes(_ name: W3C.CSSOM.CustomIdent, _ keyframes: [W3C.CSS.Rule]) -> Self {
        .at(.init(W3C.CSS.Keyframes.identifier, name.description, .rules(keyframes)))
    }

    public static func keyframe(_ selectors: [W3C.CSS.Keyframes.KeyframeSelector], _ declarations: [W3C.CSS.Declaration]) -> Self {
        .qualified(.init(W3C.CSS.Serialization.joined(selectors, separator: ", ", { $0.description }), declarations))
    }
}
