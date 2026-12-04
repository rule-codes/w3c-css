public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum AnimationName: Property {

        case none

        case keyframes(KeyFramesName)

        case global(Global)
    }
}

extension W3C.CSS.AnimationName {
    public static let property: String = "animation-name"
}

extension W3C.CSS.AnimationName {
}

extension W3C.CSS.AnimationName.KeyFramesName {
    public var description: String {
        switch self {
        case .customIdent(let ident):
            ident.description

        case .string(let cSSString):
            cSSString.description
        }
    }
}

extension W3C.CSS.AnimationName: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .keyframes(let name):
            return name.description

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.AnimationName: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        if value.lowercased() == "none" {
            self = .none
        } else if value.starts(with: "\"") && value.hasSuffix("\"") {

            let trimmed = String(value.dropFirst().dropLast())
            self = .keyframes(.string(.init(trimmed)))
        } else if value.starts(with: "'") && value.hasSuffix("'") {

            let trimmed = String(value.dropFirst().dropLast())
            self = .keyframes(.string(.init(trimmed)))
        } else {

            self = .keyframes(.customIdent(.init(value)))
        }
    }
}

extension W3C.CSS.AnimationName {
    /// The keyframes rule of this name: the identifier the `@keyframes` rule is declared with.
    public static func keyframes(named name: W3C.CSSOM.CustomIdent) -> W3C.CSS.AnimationName {
        .keyframes(.customIdent(.init(name.value)))
    }
}
