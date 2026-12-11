public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationRangeStart: Property, LengthPercentageConvertible {

        case normal

        case lengthPercentage(LengthPercentage)

        case namedRange(TimelineRangeName, Percentage? = nil)

        case global(Global)
    }
}

extension W3C.CSS.AnimationRangeStart {
    public static let property: String = "animation-range-start"
}

extension W3C.CSS.AnimationRangeStart: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .lengthPercentage(let lp):
            return lp.description

        case .namedRange(let name, let percentage):
            guard let percentage else {
                return name.rawValue
            }
            return "\(name.rawValue) \(percentage)"

        case .global(let global):
            return global.description
        }
    }
}
