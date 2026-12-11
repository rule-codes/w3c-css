public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FillOpacity: Property {

        case number(Number)

        case percentage(Percentage)

        case global(Global)
    }
}

extension W3C.CSS.FillOpacity {
    public static let property: String = "fill-opacity"

    public var description: String {
        switch self {
        case .number(.calculation(let calculation)):
            return calculation.description

        case .number(.literal(let value)):

            let clampedValue = Swift.max(0, Swift.min(1, value))

            guard clampedValue == Double(Int(clampedValue)) else {

                let rounded = (clampedValue * 100).rounded() / 100
                return String(rounded)
            }
            return "\(Int(clampedValue))"

        case .percentage(let percentage):
            return percentage.description

        case .global(let value):
            return value.description
        }
    }
}
