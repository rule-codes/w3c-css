public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum HangingPunctuation: Property {

        case none

        case options([HangingPunctuationOption])

        case global(Global)

        public init(_ options: [HangingPunctuationOption]) {
            self =
                if options.isEmpty {
                    .none
                } else {
                    .options(options)
                }
        }

        public init(_ options: HangingPunctuationOption...) {
            self.init(options)
        }
    }
}

extension W3C.CSS.HangingPunctuation {
    public static let property: String = "hanging-punctuation"
}

extension W3C.CSS.HangingPunctuation: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .options(let options):
            return W3C.CSS.Serialization.joined(options, separator: " ") { hangingPunctuationOption in hangingPunctuationOption.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.HangingPunctuation {

    public static var first: W3C.CSS.HangingPunctuation {
        .options([.first])
    }

    public static var last: W3C.CSS.HangingPunctuation {
        .options([.last])
    }

    public static var allowEnd: W3C.CSS.HangingPunctuation {
        .options([.allowEnd])
    }

    public static var firstAndLast: W3C.CSS.HangingPunctuation {
        .options([.first, .last])
    }

    public static var firstAndAllowEnd: W3C.CSS.HangingPunctuation {
        .options([.first, .allowEnd])
    }

    public static var all: W3C.CSS.HangingPunctuation {
        .options([.first, .last, .allowEnd])
    }
}
