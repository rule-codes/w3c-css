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

    public var description: String { String(self) }
}

extension W3C.CSS.TransitionProperty: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ property: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch property {
        case .all: W3C.CSS.Serialization.append("all", into: &buffer)
        case .none: W3C.CSS.Serialization.append("none", into: &buffer)
        case .custom(let name): W3C.CSS.Declaration.Name.serialize(name, into: &buffer)
        case .list(let names): W3C.CSS.Serialization.append(names, separator: ", ", into: &buffer)
        case .global(let global): W3C.CSS.Global.serialize(global, into: &buffer)
        }
    }
}

extension W3C.CSS.TransitionProperty {
    /// The property of type `Named`: `.property(Opacity.self)`.
    public static func property<Named: W3C.CSS.Property>(_ property: Named.Type) -> W3C.CSS.TransitionProperty {
        .custom(.init(property))
    }
}
