public import Cardinal
public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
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

    /// A letter `size` lines tall that sinks `sink` lines.
    public static func raised(size: Double, sink: Cardinal) -> W3C.CSS.InitialLetter {
        .sized(size: size, sink: Int(clamping: sink))
    }

    @available(*, deprecated, message: "rewrite: raised(size: $0, sink: Cardinal(UInt(clamping: $1)))")
    @_disfavoredOverload
    public static func raised(size: Double, sink: some BinaryInteger) -> W3C.CSS.InitialLetter {
        .sized(size: size, sink: Int(sink))
    }
}
