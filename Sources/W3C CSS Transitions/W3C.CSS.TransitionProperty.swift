public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum TransitionProperty: Property {

        case all

        case none

        /// One property, by name: an identifier, written without quotes.
        case custom(Declaration.Name)

        case list([Declaration.Name])

        case global(Global)

        public init(_ properties: [Declaration.Name]) {
            self =
                if properties.isEmpty {
                    .none
                } else if properties.count == 1 {
                    .custom(properties[0])
                } else {
                    .list(properties)
                }
        }

        public init(_ properties: Declaration.Name...) {
            self.init(properties)
        }
    }
}

extension W3C.CSS.TransitionProperty {
    public static let property: String = "transition-property"

    public var description: String {
        switch self {
        case .all:
            return "all"

        case .none:
            return "none"

        case .custom(let property):
            return property.description

        case .list(let properties):
            return properties.map(\.description).joined(separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TransitionProperty {
    /// The property of type `Named`: `.property(Opacity.self)`.
    public static func property<Named: W3C.CSS.Property>(_ property: Named.Type) -> W3C.CSS.TransitionProperty {
        .custom(.init(property))
    }
}
