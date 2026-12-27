public import W3C_CSS

extension W3C.CSS {
    public protocol DescriptorRule: AtRule, CustomStringConvertible {
        var descriptors: [Declaration] { get set }
    }
}

extension W3C.CSS.DescriptorRule {
    public var rule: W3C.CSS.Rule {
        .at(.init(Self.identifier, prelude, .declarations(descriptors)))
    }

    public var description: String { rule.description }

    public func setting(_ name: String, _ value: String) -> Self {
        var copy = self
        copy.descriptors.set(W3C.CSS.Declaration(name: .init(name), value: value))
        return copy
    }
}
