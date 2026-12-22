public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Marker: Property {

        case all(Value)

        case global(Global)
    }
}

extension W3C.CSS.Marker {
    public static let property: String = "marker"

}

extension W3C.CSS.Marker.Value {
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .url(let url):
            return url.description
        }
    }
}

extension W3C.CSS.Marker {
    public var description: String {
        switch self {
        case .all(let value):
            return value.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Marker {

    public static let none = W3C.CSS.Marker.all(.none)

    public static func reference(id: String) -> Self {
        .all(.url(W3C.CSSOM.Url("#\(id)")))
    }

    public static func externalReference(file: W3C.CSSOM.Url, id: String) -> Self {
        .all(.url(W3C.CSSOM.Url("\(file.value)#\(id)")))
    }
}
