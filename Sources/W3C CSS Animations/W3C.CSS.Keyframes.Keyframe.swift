public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Keyframes {
    /// One keyframe: where in the animation it holds, and what it declares there.
    public struct Keyframe: Sendable, Hashable {
        public var selectors: [KeyframeSelector]
        public var declarations: [W3C.CSS.Declaration]

        public init(selectors: [KeyframeSelector], declarations: [W3C.CSS.Declaration]) {
            self.selectors = selectors
            self.declarations = declarations
        }
    }
}
