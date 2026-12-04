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

    public func inherits(_ value: Bool) -> W3C.CSS.Rule.Property {
        setting("inherits", value ? "true" : "false")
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

extension W3C.CSS.Rule.Property {

    public enum SyntaxType: String, Hashable, Sendable {

        case universal = "*"

        case color = "<color>"

        case length = "<length>"

        case percentage = "<percentage>"

        case lengthPercentage = "<length-percentage>"

        case number = "<number>"

        case integer = "<integer>"

        case angle = "<angle>"

        case time = "<time>"

        case resolution = "<resolution>"

        case transformFunction = "<transform-function>"

        case customIdent = "<custom-ident>"

        case image = "<image>"

        case url = "<url>"

        case gradient = "<gradient>"
    }
}

extension W3C.CSS.Rule.Property.SyntaxType {

    public static func oneOrMore(_ type: W3C.CSS.Rule.Property.SyntaxType) -> String {
        "\(type.rawValue)+"
    }

    public static func zeroOrMore(_ type: W3C.CSS.Rule.Property.SyntaxType) -> String {
        "\(type.rawValue)*"
    }

    public static func list(_ type: W3C.CSS.Rule.Property.SyntaxType) -> String {
        "\(type.rawValue)#"
    }

    public static func either(_ type1: W3C.CSS.Rule.Property.SyntaxType, _ type2: W3C.CSS.Rule.Property.SyntaxType) -> String {
        "\(type1.rawValue) | \(type2.rawValue)"
    }

    public static func any(_ types: W3C.CSS.Rule.Property.SyntaxType...) -> String {
        let typeList = types.map { $0.rawValue }.joined(separator: " | ")
        return "[ \(typeList) ]+"
    }
}
