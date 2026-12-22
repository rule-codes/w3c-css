public import W3C_CSS
public import W3C_CSS_Syntax

extension W3C.CSS {
    @frozen public struct FontFeatureValues: AtRule, CustomStringConvertible {
        public var families: [String]
        public var blocks: [Block] = []

        public init(_ family: String) {
            self.families = [family]
        }

        public init(_ families: [String]) {
            self.families = families
        }
    }
}

extension W3C.CSS.FontFeatureValues {
    public static let identifier: String = "font-feature-values"

    public var prelude: String {
        W3C.CSS.Serialization.joined(families, separator: ", ") { W3C.CSSOM.String($0).description }
    }

    public var rule: W3C.CSS.Rule {
        .at(.init(Self.identifier, prelude, .rules(blocks.map { .at(.init($0.name, "", .declarations($0.declarations))) })))
    }

    public var description: String { rule.description }

    private func naming(_ block: String, _ values: some Swift.Sequence<(String, String)>) -> W3C.CSS.FontFeatureValues {
        var copy = self
        let declarations = values.map { W3C.CSS.Declaration(name: .init(W3C.CSSOM.Ident($0.0)), value: $0.1) }
        guard let index = copy.blocks.firstIndex(where: { $0.name == block }) else {
            copy.blocks.append(Block(block, declarations))
            return copy
        }
        for declaration in declarations {
            if let existing = copy.blocks[index].declarations.firstIndex(where: { $0.name == declaration.name }) {
                copy.blocks[index].declarations[existing] = declaration
            } else {
                copy.blocks[index].declarations.append(declaration)
            }
        }
        return copy
    }

    public func styleset(_ features: KeyValuePairs<String, [Int]>) -> W3C.CSS.FontFeatureValues {
        naming("styleset", features.lazy.map { ($0.key, W3C.CSS.Serialization.joined($0.value, separator: " ")) })
    }

    public func stylistic(_ features: KeyValuePairs<String, Int>) -> W3C.CSS.FontFeatureValues {
        naming("stylistic", features.lazy.map { ($0.key, String($0.value)) })
    }

    public func swash(_ features: KeyValuePairs<String, Int>) -> W3C.CSS.FontFeatureValues {
        naming("swash", features.lazy.map { ($0.key, String($0.value)) })
    }

    public func annotation(_ features: KeyValuePairs<String, Int>) -> W3C.CSS.FontFeatureValues {
        naming("annotation", features.lazy.map { ($0.key, String($0.value)) })
    }

    public func ornaments(_ features: KeyValuePairs<String, Int>) -> W3C.CSS.FontFeatureValues {
        naming("ornaments", features.lazy.map { ($0.key, String($0.value)) })
    }

    public func characterVariant(_ features: KeyValuePairs<String, (Int, Int?)>) -> W3C.CSS.FontFeatureValues {
        naming(
            "character-variant",
            features.lazy.map { name, values in
                (name, values.1.map { "\(values.0) \($0)" } ?? String(values.0))
            }
        )
    }
}
