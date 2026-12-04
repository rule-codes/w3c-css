public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum TextAutospace: Property {

        case none

        case options([TextAutospaceOption])

        case global(Global)

        public init(_ options: [TextAutospaceOption]) {
            self =
                if options.isEmpty {
                    .none
                } else {
                    .options(options)
                }
        }

        public init(_ options: TextAutospaceOption...) {
            self.init(options)
        }
    }
}

extension W3C.CSS.TextAutospace {
    public static let property: String = "text-autospace"
}

extension W3C.CSS.TextAutospace: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .options(let options):
            return options.map { textAutospaceOption in textAutospaceOption.rawValue }.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextAutospace {

    public static func ideographicLatinSpacing() -> Self {
        .options([.ideographAlpha])
    }

    public static func fullIdeographicSpacing() -> Self {
        .options([.ideographAlpha, .ideographNumeric, .ideographParenthesis])
    }

    public static func maxSpacing() -> Self {
        .options([.all])
    }
}
