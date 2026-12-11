public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Filter: Property {

        case none

        case filter(FilterFunction)

        case filters([FilterFunction])

        case url(W3C.CSSOM.Url)

        case global(Global)
    }
}

extension W3C.CSS.Filter {
    public static let property: String = "filter"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .filter(let filter):
            return filter.description

        case .filters(let filters):
            return W3C.CSS.Serialization.joined(filters, separator: " ")

        case .url(let url):
            return url.description

        case .global(let value):
            return value.description
        }
    }
}
