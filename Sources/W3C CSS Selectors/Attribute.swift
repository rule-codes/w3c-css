public import W3C
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct AttributeSelector: Sendable, Hashable {

        public let attribute: String

        public let namespace: W3C.CSS.Selector.Namespace?

        public let value: String?

        public let `operator`: Operator?

        public let modifier: Modifier?

        public init(attribute: String, namespace: W3C.CSS.Selector.Namespace? = nil) {
            self.attribute = attribute
            self.namespace = namespace
            self.value = nil
            self.operator = nil
            self.modifier = nil
        }

        public init(
            attribute: String,
            value: String,
            operator: Operator,
            modifier: Modifier? = nil,
            namespace: W3C.CSS.Selector.Namespace? = nil
        ) {
            self.attribute = attribute
            self.namespace = namespace
            self.value = value
            self.operator = `operator`
            self.modifier = modifier
        }

    }
}

extension W3C.CSS.AttributeSelector: CustomStringConvertible {

    public var description: String {
        let name = (namespace?.description ?? "") + W3C.CSSOM.Ident(attribute).description
        guard let value, let `operator` else {
            return "[\(name)]"
        }

        let flag = modifier.map { " " + $0.description } ?? ""
        return "[\(name)\(Self.spelling(of: `operator`))\(W3C.CSSOM.String(value))\(flag)]"
    }

    private static func spelling(of symbol: Operator) -> String {
        symbol.rawValue
    }
}
