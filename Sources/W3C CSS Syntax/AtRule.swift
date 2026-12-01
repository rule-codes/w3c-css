public import W3C_CSS_Shared

/// The prelude of an at-rule, kept as a value and serialized when the rule is written.
public protocol AtRule: Hashable, Sendable {
    /// The at-rule's name, without its `@`.
    static var identifier: String { get }

    /// The prelude between the name and the block, serialized; empty where the rule has none.
    var prelude: String { get }
}

extension AtRule {
    /// The at-rule's head: `@`, its name and its prelude.
    public var rawValue: String {
        "@" + Self.identifier + (prelude.isEmpty ? "" : " " + prelude)
    }
}

/// An at-rule whose block holds descriptors (CSS Syntax Level 3, section 5.4.4), in the order they were set.
public protocol DescriptorRule: AtRule, CustomStringConvertible {
    var descriptors: [Declaration] { get set }
}

extension DescriptorRule {
    /// The rule, to be written into a style sheet.
    public var rule: W3C.CSS.Rule {
        .at(.init(Self.identifier, prelude, .declarations(descriptors)))
    }

    public var description: String { rule.description }

    /// The rule with a descriptor set: one already set keeps its place and takes the new value.
    public func setting(_ name: String, _ value: String) -> Self {
        var copy = self
        let descriptor = Declaration(name: .init(name), value: value)
        if let index = copy.descriptors.firstIndex(where: { $0.name == descriptor.name }) {
            copy.descriptors[index] = descriptor
        } else {
            copy.descriptors.append(descriptor)
        }
        return copy
    }
}
