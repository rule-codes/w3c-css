public import W3C_CSS_Shared

extension W3C.CSS.Variable {
    /// A custom property set to a value: a property whose name is the variable's.
    public struct Assignment: Sendable, Hashable {

        public let variable: W3C.CSS.Variable<Value>

        /// The value as it is written in the declaration.
        public let description: String

        public init(_ variable: W3C.CSS.Variable<Value>, description: String) {
            self.variable = variable
            self.description = description
        }
    }
}

extension W3C.CSS.Variable.Assignment: W3C.CSS.Property {

    /// A custom property has no fixed name; the declaration takes it from the variable.
    public static var property: String { "--" }

    public var declaration: W3C.CSS.Declaration {
        W3C.CSS.Declaration(name: .init(variable.name), value: description)
    }

    public static func global(_ global: W3C.CSS.Global) -> Self {
        Self(W3C.CSS.Variable(""), description: global.description)
    }
}

extension W3C.CSS.Variable where Value: CustomStringConvertible {
    /// This custom property set to `value`, as a property a rule can hold.
    public func assignment(_ value: Value) -> Assignment {
        Assignment(self, description: value.description)
    }
}

extension W3C.CSS.Variable {
    /// This custom property set to a CSS-wide keyword or to another custom property's value.
    public func assignment(_ global: W3C.CSS.Global) -> Assignment {
        Assignment(self, description: global.description)
    }
}
