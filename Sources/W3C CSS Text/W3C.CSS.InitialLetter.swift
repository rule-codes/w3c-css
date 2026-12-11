public import Cardinal
public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum InitialLetter: Property {

        case normal

        case sized(size: Double, sink: Int?)

        case global(Global)
    }
}

extension W3C.CSS.InitialLetter {
    public static let property: String = "initial-letter"
    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .sized(let size, let sink):
            if let sink {
                return "\(size) \(sink)"
            }
            return "\(size)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.InitialLetter {

    public static func drop(size: Double) -> W3C.CSS.InitialLetter {
        .sized(size: size, sink: nil)
    }

    public static func raised(size: Double, sink: Cardinal) -> W3C.CSS.InitialLetter {
        .sized(size: size, sink: Int(clamping: sink))
    }
}
