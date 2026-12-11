public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MarginTrim: Property {

        case none

        case block

        case blockStart

        case blockEnd

        case inline

        case inlineStart

        case inlineEnd

        case edges([Edge])

        case global(Global)
    }
}

extension W3C.CSS.MarginTrim {
    public static let property: String = "margin-trim"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .block:
            return "block"

        case .blockStart:
            return "block-start"

        case .blockEnd:
            return "block-end"

        case .inline:
            return "inline"

        case .inlineStart:
            return "inline-start"

        case .inlineEnd:
            return "inline-end"

        case .edges(let edges):
            return W3C.CSS.Serialization.joined(edges, separator: " ") { edge in edge.rawValue }

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MarginTrim {

    public static let all = W3C.CSS.MarginTrim.edges([.blockStart, .blockEnd, .inlineStart, .inlineEnd])

    public static func trim(_ edges: Edge...) -> W3C.CSS.MarginTrim {
        .edges(edges)
    }
}
