public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Marker: Property {

        case all(Value)

        case individual(start: Value?, mid: Value?, end: Value?)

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

        case .individual(let start, let mid, let end):
            var parts: [String] = []

            if let start {
                parts.append(start.description)
            }

            if let mid {
                parts.append(mid.description)
            }

            if let end {
                parts.append(end.description)
            }

            return parts.joined(separator: " ")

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

    public static func positions(
        start: Value? = nil,
        mid: Value? = nil,
        end: Value? = nil
    ) -> Self {
        .individual(start: start, mid: mid, end: end)
    }

    public static func start(_ value: Value) -> Self {
        .individual(start: value, mid: nil, end: nil)
    }

    public static func mid(_ value: Value) -> Self {
        .individual(start: nil, mid: value, end: nil)
    }

    public static func end(_ value: Value) -> Self {
        .individual(start: nil, mid: nil, end: value)
    }
}
