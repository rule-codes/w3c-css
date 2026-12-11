public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackdropFilter: Property {

        case none

        case filter(FilterFunction)

        case filters([FilterFunction])

        case url(W3C.CSSOM.Url)

        case combined(url: W3C.CSSOM.Url, filters: [FilterFunction])

        case global(Global)
    }
}

extension W3C.CSS.BackdropFilter {
    public static let property: String = "backdrop-filter"

    public static func filters(_ filters: W3C.CSS.FilterFunction...) -> W3C.CSS.BackdropFilter {
        return Self.filters(filters)
    }

}

extension W3C.CSS.BackdropFilter: CustomStringConvertible {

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

        case .combined(let url, let filters):
            let filterString = W3C.CSS.Serialization.joined(filters, separator: " ")
            return "\(url.description) \(filterString)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BackdropFilter {

    public static func blur(_ radius: W3C.CSS.Length) -> W3C.CSS.BackdropFilter {
        .filter(.blur(radius))
    }

    public static func brightness(_ amount: Double) -> W3C.CSS.BackdropFilter {
        .filter(.brightness(amount))
    }

    public static func contrast(_ amount: Double) -> W3C.CSS.BackdropFilter {
        .filter(.contrast(amount))
    }

    public static func dropShadow(
        offsetX: W3C.CSS.Length,
        offsetY: W3C.CSS.Length,
        blurRadius: W3C.CSS.Length?,
        color: W3C.CSS.Color?
    ) -> W3C.CSS.BackdropFilter {
        .filter(
            .dropShadow(offsetX: offsetX, offsetY: offsetY, blurRadius: blurRadius, color: color)
        )
    }

    public static func grayscale(_ amount: Double) -> W3C.CSS.BackdropFilter {
        .filter(.grayscale(amount))
    }

    public static func hueRotate(_ angle: W3C.CSS.Angle) -> W3C.CSS.BackdropFilter {
        .filter(.hueRotate(angle))
    }

    public static func invert(_ amount: Double) -> W3C.CSS.BackdropFilter {
        .filter(.invert(amount))
    }

    public static func opacity(_ amount: Double) -> W3C.CSS.BackdropFilter {
        .filter(.opacity(amount))
    }

    public static func saturate(_ amount: Double) -> W3C.CSS.BackdropFilter {
        .filter(.saturate(amount))
    }

    public static func sepia(_ amount: Double) -> W3C.CSS.BackdropFilter {
        .filter(.sepia(amount))
    }

    public static func urlWithFilters(_ url: W3C.CSSOM.Url, _ filters: [W3C.CSS.FilterFunction]) -> W3C.CSS.BackdropFilter {
        return .combined(url: url, filters: filters)
    }
}
