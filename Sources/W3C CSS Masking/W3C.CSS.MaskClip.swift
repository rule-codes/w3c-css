public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum MaskClip: Property {

        case borderBox

        case paddingBox

        case contentBox

        case marginBox

        case fillBox

        case strokeBox

        case viewBox

        case noClip

        case multiple([MaskClip])

        case global(Global)
    }
}

extension W3C.CSS.MaskClip {
    public static let property: String = "mask-clip"
}

extension W3C.CSS.MaskClip: CustomStringConvertible {

    public var description: String {
        switch self {
        case .borderBox:
            return "border-box"

        case .paddingBox:
            return "padding-box"

        case .contentBox:
            return "content-box"

        case .marginBox:
            return "margin-box"

        case .fillBox:
            return "fill-box"

        case .strokeBox:
            return "stroke-box"

        case .viewBox:
            return "view-box"

        case .noClip:
            return "no-clip"

        case .multiple(let clips):
            return W3C.CSS.Serialization.joined(clips, separator: ", ")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.MaskClip {

    public static let `default` = W3C.CSS.MaskClip.borderBox

    public static func values(_ clips: [W3C.CSS.MaskClip]) -> W3C.CSS.MaskClip {
        if clips.count == 1, case let clip = clips[0] {
            return clip
        }
        return .multiple(clips)
    }

    public static func values(_ clips: W3C.CSS.MaskClip...) -> W3C.CSS.MaskClip {
        values(clips)
    }
}
