public import W3C_CSS
public import W3C_CSS_Images
import W3C_CSS_Positioning
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Mask: Property {

        case none

        case configuration(Configuration)

        case layers([Configuration])

        case global(Global)
    }
}

extension W3C.CSS.Mask {
    public static let property: String = "mask"

    public static func url(_ url: W3C.CSSOM.Url) -> W3C.CSS.Mask {
        return .configuration(Configuration(.url(url)))
    }

    public static func gradient(_ gradient: W3C.CSS.Gradient) -> W3C.CSS.Mask {
        return .configuration(Configuration(.image(.gradient(gradient))))
    }
}

extension W3C.CSS.Mask: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .configuration(let config):
            return config.description

        case .layers(let configs):
            return W3C.CSS.Serialization.joined(configs, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}
