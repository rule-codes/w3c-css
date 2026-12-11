public import W3C_CSS

extension W3C.CSS.Variable {
    @frozen public struct Assignment: Sendable, Hashable {

        public let variable: W3C.CSS.Variable<Value>

        public let description: String

        public init(_ variable: W3C.CSS.Variable<Value>, description: String) {
            self.variable = variable
            self.description = description
        }
    }
}

extension W3C.CSS.Variable.Assignment: W3C.CSS.Property {

    public static var property: String { "--" }

    public var declaration: W3C.CSS.Declaration {
        W3C.CSS.Declaration(name: .init(variable.name), value: description)
    }

    public static func global(_ global: W3C.CSS.Global) -> Self {
        Self(W3C.CSS.Variable(""), description: global.description)
    }
}

extension W3C.CSS.Variable where Value: CustomStringConvertible {
    public func assignment(_ value: Value) -> Assignment {
        Assignment(self, description: value.description)
    }
}

extension W3C.CSS.Variable {
    public func assignment(_ global: W3C.CSS.Global) -> Assignment {
        Assignment(self, description: global.description)
    }
}
