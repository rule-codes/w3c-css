public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackgroundRepeat: Property {

        case single(RepeatStyle)

        case twoValue(RepeatStyle, RepeatStyle)

        case multiple([BackgroundRepeat])

        case global(Global)

        public init(_ style: RepeatStyle) {
            self = .single(style)
        }

        public init(_ horizontal: RepeatStyle, _ vertical: RepeatStyle) {
            self = .twoValue(horizontal, vertical)
        }

        public init(_ repeats: [BackgroundRepeat]) {
            self =
                if repeats.count == 1 {
                    repeats[0]
                } else {
                    .multiple(repeats)
                }
        }
    }
}

extension W3C.CSS.BackgroundRepeat {
    public static let property: String = "background-repeat"
}

extension W3C.CSS.BackgroundRepeat {
}

extension W3C.CSS.BackgroundRepeat: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let style):
            return style.rawValue

        case .twoValue(let horizontal, let vertical):

            return if horizontal == .repeat && vertical == .noRepeat {
                RepeatStyle.repeatX.rawValue
            } else if horizontal == .noRepeat && vertical == .repeat {
                RepeatStyle.repeatY.rawValue
            } else {
                "\(horizontal.rawValue) \(vertical.rawValue)"
            }

        case .multiple(let repeats):
            return W3C.CSS.Serialization.joined(repeats, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BackgroundRepeat {

    public static let `default` = W3C.CSS.BackgroundRepeat(.repeat)

    public static let `repeat` = W3C.CSS.BackgroundRepeat(.repeat)

    public static let noRepeat = W3C.CSS.BackgroundRepeat(.noRepeat)

    public static let repeatX = W3C.CSS.BackgroundRepeat(.repeatX)

    public static let repeatY = W3C.CSS.BackgroundRepeat(.repeatY)

    public static let space = W3C.CSS.BackgroundRepeat(.space)

    public static let round = W3C.CSS.BackgroundRepeat(.round)

    public static func values(_ repeats: [W3C.CSS.BackgroundRepeat]) -> W3C.CSS.BackgroundRepeat {
        W3C.CSS.BackgroundRepeat(repeats)
    }

    public static func values(_ repeats: W3C.CSS.BackgroundRepeat...) -> W3C.CSS.BackgroundRepeat {
        values(repeats)
    }
}
