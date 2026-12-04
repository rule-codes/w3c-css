public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS.Rule {
    /// The `@property` rule (CSS Properties and Values API Level 1, section 3): a custom property's
    /// syntax, whether it inherits, and its initial value, in the order set.
    public struct Property: W3C.CSS.DescriptorRule {
        public var name: W3C.CSSOM.DashedIdent
        public var descriptors: [W3C.CSS.Declaration] = []

        public init(_ name: W3C.CSSOM.DashedIdent) {
            self.name = name
        }
    }
}

extension W3C.CSS.Rule.Property {
    public static let identifier: String = "property"

    public var prelude: String { name.description }
}

extension W3C.CSS.Rule.Property {

    public static func define(_ name: String) -> W3C.CSS.Rule.Property {
        Self(W3C.CSSOM.DashedIdent(name))
    }

    public func syntax(_ value: SyntaxType) -> W3C.CSS.Rule.Property {
        syntax(value.rawValue)
    }

    public func syntax(_ customSyntax: String) -> W3C.CSS.Rule.Property {
        setting("syntax", W3C.CSSOM.String(customSyntax).description)
    }

    public func inherits(_ value: Inheritance) -> W3C.CSS.Rule.Property {
        setting("inherits", value == .inherited ? "true" : "false")
    }

    public func initialValue(_ value: String) -> W3C.CSS.Rule.Property {
        setting("initial-value", value)
    }

    public func initialValue(_ value: W3C.CSS.Color) -> W3C.CSS.Rule.Property {
        setting("initial-value", value.description)
    }

    public func initialValue(_ value: W3C.CSS.Length) -> W3C.CSS.Rule.Property {
        setting("initial-value", value.description)
    }

    public func initialValue(_ value: W3C.CSS.LengthPercentage) -> W3C.CSS.Rule.Property {
        setting("initial-value", value.description)
    }
}

