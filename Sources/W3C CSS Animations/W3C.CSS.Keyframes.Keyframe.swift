public import W3C_CSS
import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS.Keyframes {
    @frozen public struct Keyframe: Sendable, Hashable {
        public var selectors: [KeyframeSelector]
        public var declarations: [W3C.CSS.Declaration]

        public init(selectors: [KeyframeSelector], declarations: [W3C.CSS.Declaration]) {
            self.selectors = selectors
            self.declarations = declarations
        }
    }
}
