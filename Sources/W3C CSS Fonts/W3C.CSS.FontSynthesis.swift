public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum FontSynthesis: Property {

        case none

        case weight

        case style

        case smallCaps

        case position

        case combination([SynthesisOption])

        case global(Global)
    }
}

extension W3C.CSS.FontSynthesis {
    public static let property: String = "font-synthesis"

}

extension W3C.CSS.FontSynthesis.SynthesisOption {
    public var description: String {
        return rawValue
    }
}

extension W3C.CSS.FontSynthesis {
    public var description: String {
        switch self {
        case .none:
            return "none"

        case .weight:
            return "weight"

        case .style:
            return "style"

        case .smallCaps:
            return "small-caps"

        case .position:
            return "position"

        case .combination(let options):
            return W3C.CSS.Serialization.joined(options, separator: " ")

        case .global(let value):
            return value.description
        }
    }
}
