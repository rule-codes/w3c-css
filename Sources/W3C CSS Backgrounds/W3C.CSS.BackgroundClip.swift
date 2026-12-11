public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum BackgroundClip: Property {

        case borderBox

        case paddingBox

        case contentBox

        case text

        case borderArea

        case multiple([BackgroundClip])

        case global(Global)
    }
}

extension W3C.CSS.BackgroundClip {
    public static let property: String = "background-clip"
}

extension W3C.CSS.BackgroundClip: CustomStringConvertible {

    public var description: String {
        switch self {
        case .borderBox:
            return "border-box"

        case .paddingBox:
            return "padding-box"

        case .contentBox:
            return "content-box"

        case .text:
            return "text"

        case .borderArea:
            return "border-area"

        case .multiple(let clips):
            return W3C.CSS.Serialization.joined(clips, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.BackgroundClip {

    public static let `default` = W3C.CSS.BackgroundClip.borderBox

    public static func values(_ clips: [W3C.CSS.BackgroundClip]) -> W3C.CSS.BackgroundClip {
        if clips.count == 1, case let clip = clips[0] {
            return clip
        }
        return .multiple(clips)
    }

    public static func values(_ clips: W3C.CSS.BackgroundClip...) -> W3C.CSS.BackgroundClip {
        values(clips)
    }
}
