public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackgroundAttachment: Property {

        case scroll

        case fixed

        case local

        case multiple([BackgroundAttachment])

        case global(Global)
    }
}

extension W3C.CSS.BackgroundAttachment {
    public static let property: String = "background-attachment"
}

extension W3C.CSS.BackgroundAttachment: CustomStringConvertible {

    public var description: String {
        switch self {
        case .scroll:
            return "scroll"

        case .fixed:
            return "fixed"

        case .local:
            return "local"

        case .multiple(let attachments):
            return W3C.CSS.Serialization.joined(attachments, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BackgroundAttachment {

    public static let `default` = W3C.CSS.BackgroundAttachment.scroll

    public static func values(_ attachments: [W3C.CSS.BackgroundAttachment]) -> W3C.CSS.BackgroundAttachment {
        if attachments.count == 1, case let attachment = attachments[0] {
            return attachment
        }
        return .multiple(attachments)
    }

    public static func values(_ attachments: W3C.CSS.BackgroundAttachment...) -> W3C.CSS.BackgroundAttachment {
        values(attachments)
    }
}
