public import W3C_CSS_Shared
public import W3C_CSS_Syntax
import W3C_CSS_Values

extension W3C.CSS {
    /// The `@keyframes` rule (CSS Animations Level 1, section 3): an animation's name and its keyframes,
    /// in the order given.
    public struct Keyframes: AtRule, CustomStringConvertible {
        public var name: W3C.CSSOM.CustomIdent
        public var keyframes: [Keyframe] = []

        public init(_ name: W3C.CSSOM.CustomIdent) {
            self.name = name
        }

        public init(_ name: String) {
            self.init(W3C.CSSOM.CustomIdent(name))
        }
    }
}

extension W3C.CSS.Keyframes {
    public static let identifier: String = "keyframes"

    public var prelude: String { name.description }

    /// The rule, to be written into a style sheet.
    public var rule: W3C.CSS.Rule {
        .keyframes(name, keyframes.map { .keyframe($0.selectors, $0.declarations) })
    }

    public var description: String { rule.description }
}

extension W3C.CSS.Keyframes {

    public func keyframe(_ selector: KeyframeSelector, _ styles: KeyValuePairs<String, String>) -> W3C.CSS.Keyframes {
        keyframe([selector], styles)
    }

    /// The rules with a keyframe added; one at the same selectors takes the declarations, a property
    /// already declared there keeping its place.
    public func keyframe(_ selectors: [KeyframeSelector], _ styles: KeyValuePairs<String, String>) -> W3C.CSS.Keyframes {
        var copy = self
        let declarations = styles.map { W3C.CSS.Declaration(name: .init($0.key), value: $0.value) }
        guard let index = copy.keyframes.firstIndex(where: { $0.selectors == selectors }) else {
            copy.keyframes.append(Keyframe(selectors: selectors, declarations: declarations))
            return copy
        }
        for declaration in declarations {
            if let existing = copy.keyframes[index].declarations.firstIndex(where: { $0.name == declaration.name }) {
                copy.keyframes[index].declarations[existing] = declaration
            } else {
                copy.keyframes[index].declarations.append(declaration)
            }
        }
        return copy
    }
}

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

    public enum KeyframeSelector: Sendable, Hashable {

        case from

        case to

        case percentage(Int)

        case timelineRange(String, Int)
    }
}

extension W3C.CSS.Keyframes.KeyframeSelector {
    public var rawValue: String {
        switch self {
        case .from:
            return "from"

        case .to:
            return "to"

        case .percentage(let value):
            return "\(value)%"

        case .timelineRange(let name, let value):
            return "\(W3C.CSSOM.Ident(name)) \(value)%"
        }
    }
}
