public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum TransitionBehavior: Property {

        case allowDiscrete

        case normal

        case global(Global)
    }
}

extension W3C.CSS.TransitionBehavior {
    public static let property: String = "transition-behavior"

    public var description: String { String(self) }
}

extension W3C.CSS.TransitionBehavior: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ behavior: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch behavior {
        case .allowDiscrete: W3C.CSS.Serialization.append("allow-discrete", into: &buffer)
        case .normal: W3C.CSS.Serialization.append("normal", into: &buffer)
        case .global(let global): W3C.CSS.Global.serialize(global, into: &buffer)
        }
    }
}
