public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ShapeImageThreshold: Property {

        case value(Double)

        case global(Global)
    }
}

extension W3C.CSS.ShapeImageThreshold {
    public static let property: String = "shape-image-threshold"

    public var description: String {
        switch self {
        case .value(let threshold):

            let clampedValue = Swift.min(1.0, Swift.max(0.0, threshold))
            return String(clampedValue)

        case .global(let global):
            return global.description
        }
    }

    public static func alpha(_ threshold: Double) -> Self {
        .value(threshold)
    }
}
