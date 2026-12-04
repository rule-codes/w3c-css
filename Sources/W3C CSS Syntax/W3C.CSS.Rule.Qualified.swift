public import W3C_CSS_Shared

extension W3C.CSS.Rule {
    /// A qualified rule whose prelude is kept as text: a keyframe inside `@keyframes`, or a nested
    /// style rule whose selector is written as text, such as `&:hover`.
    public struct Qualified: Sendable, Hashable {
        public var prelude: String
        public var declarations: [W3C.CSS.Declaration]

        public init(_ prelude: String, _ declarations: [W3C.CSS.Declaration]) {
            self.prelude = prelude
            self.declarations = declarations
        }
    }
}

extension W3C.CSS.Rule.Qualified: CustomStringConvertible {
    public var description: String {
        prelude + " {" + String(block: declarations) + " }"
    }
}
