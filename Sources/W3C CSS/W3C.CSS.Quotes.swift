extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Quotes: Property {

        case none

        case auto

        case strings([Pair])

        case global(Global)

    }
}

extension W3C.CSS.Quotes {
    public static let property: String = "quotes"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .auto:
            return "auto"

        case .strings(let pairs):
            return W3C.CSS.Serialization.joined(pairs, separator: " ") { pair in
                "\(W3C.CSSOM.String(pair.first)) \(W3C.CSSOM.String(pair.second))"
            }

        case .global(let global):
            return global.description
        }
    }

    public static func pair(_ opening: String, _ closing: String) -> W3C.CSS.Quotes {
        .strings([.init(opening, closing)])
    }

    public static var doubleQuotes: W3C.CSS.Quotes {
        .pair("\"", "\"")
    }

    public static var singleQuotes: W3C.CSS.Quotes {
        .pair("'", "'")
    }

    public static var englishNestedQuotes: W3C.CSS.Quotes {
        .strings([.init("\"", "\""), .init("'", "'")])
    }

    public static var frenchQuotes: W3C.CSS.Quotes {
        .pair("«", "»")
    }

    public static var germanQuotes: W3C.CSS.Quotes {
        .pair("„", "\"")
    }
}
