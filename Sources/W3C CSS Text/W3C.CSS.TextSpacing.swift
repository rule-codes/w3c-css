public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum TextSpacing: Property {

        case normal

        case auto

        case custom([TextSpacingOption])

        case global(Global)

        public init(_ options: [TextSpacingOption]) {
            self =
                if options.isEmpty {
                    .normal
                } else {
                    .custom(options)
                }
        }

        public init(_ options: TextSpacingOption...) {
            self.init(options)
        }
    }
}

extension W3C.CSS.TextSpacing {
    public static let property: String = "text-spacing"
}

extension W3C.CSS.TextSpacing: CustomStringConvertible {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .auto:
            return "auto"

        case .custom(let options):
            return options.map { textSpacingOption in textSpacingOption.rawValue }.joined(separator: " ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.TextSpacing {

    public static var japanese: W3C.CSS.TextSpacing {
        .custom([.spaceAll])
    }

    public static var chinese: W3C.CSS.TextSpacing {
        .custom([.trimStart, .spaceAll])
    }

    public static var modernJapanese: W3C.CSS.TextSpacing {
        .custom([.trimStart, .spaceFirst])
    }
}
