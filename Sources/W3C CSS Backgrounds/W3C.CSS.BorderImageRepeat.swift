public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BorderImageRepeat: Property {

        case all(RepeatStyle)

        case horizontalVertical(RepeatStyle, RepeatStyle)

        case global(Global)

        public init(_ style: RepeatStyle) {
            self = .all(style)
        }

        public init(_ horizontal: RepeatStyle, _ vertical: RepeatStyle) {
            self = .horizontalVertical(horizontal, vertical)
        }
    }
}

extension W3C.CSS.BorderImageRepeat {
    public static let property: String = "border-image-repeat"
}

extension W3C.CSS.BorderImageRepeat {
}

extension W3C.CSS.BorderImageRepeat {

    public static let `default` = W3C.CSS.BorderImageRepeat(.stretch)

    public static let stretch = W3C.CSS.BorderImageRepeat(.stretch)

    public static let `repeat` = W3C.CSS.BorderImageRepeat(.repeat)

    public static let round = W3C.CSS.BorderImageRepeat(.round)

    public static let space = W3C.CSS.BorderImageRepeat(.space)
}

extension W3C.CSS.BorderImageRepeat: CustomStringConvertible {

    public var description: String {
        switch self {
        case .all(let style):
            return style.rawValue

        case .horizontalVertical(let horizontal, let vertical):
            return "\(horizontal.rawValue) \(vertical.rawValue)"

        case .global(let global):
            return global.description
        }
    }
}
