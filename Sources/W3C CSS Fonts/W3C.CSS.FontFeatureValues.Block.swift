public import W3C_CSS
import W3C_CSS_Syntax

extension W3C.CSS.FontFeatureValues {
    @frozen public struct Block: Sendable, Hashable {
        public var name: String
        public var declarations: [W3C.CSS.Declaration]

        public init(_ name: String, _ declarations: [W3C.CSS.Declaration]) {
            self.name = name
            self.declarations = declarations
        }
    }
}
