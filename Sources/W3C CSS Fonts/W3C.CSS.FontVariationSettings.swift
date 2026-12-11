public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontVariationSettings: Property {

        case normal

        case axes([Axis])

        case global(Global)

        public init(_ axis: String, _ value: Double) {
            self = .axes([Axis(axis, value)])
        }

        public init(_ axes: KeyValuePairs<String, Double>) {
            self =
                if axes.isEmpty {
                    .normal
                } else {
                    .axes(axes.map { Axis($0.key, $0.value) })
                }
        }
    }
}

extension W3C.CSS.FontVariationSettings {
    public static let property: String = "font-variation-settings"
}

extension W3C.CSS.FontVariationSettings: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .axes(let axes):
            let axisStrings = axes.map { axis -> String in
                "\(W3C.CSSOM.String(axis.tag)) \(axis.value.formatted(Formatter.Number()))"
            }
            return axisStrings.joined(separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.FontVariationSettings {

    public static func weight(_ value: Double) -> Self {
        .axes([Axis("wght", value)])
    }

    public static func width(_ value: Double) -> Self {
        .axes([Axis("wdth", value)])
    }

    public static func slant(_ value: Double) -> Self {
        .axes([Axis("slnt", value)])
    }

    public static func italic(_ value: Double) -> Self {
        .axes([Axis("ital", value)])
    }

    public static func opticalSize(_ value: Double) -> Self {
        .axes([Axis("opsz", value)])
    }

}
