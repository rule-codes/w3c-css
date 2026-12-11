public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum AnimationTimeline: Property {

        case none

        case auto

        case named(W3C.CSSOM.DashedIdent)

        case scroll(ScrollerValue? = nil, ScrollAxis? = nil)

        case view(ScrollAxis? = nil, ViewTimelineInset? = nil)

        case global(Global)
    }
}

extension W3C.CSS.AnimationTimeline {
    public static let property: String = "animation-timeline"
}

extension W3C.CSS.AnimationTimeline: CustomStringConvertible {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .auto:
            return "auto"

        case .named(let name):
            return name.description

        case .scroll(let scroller, let axis):
            var params: [String] = []
            if let scrollerValue = scroller {
                params.append(scrollerValue.rawValue)
            }
            if let axis {
                params.append(axis.rawValue)
            }
            return "scroll(\(params.joined(separator: " ")))"

        case .view(let axis, let inset):
            var params: [String] = []
            if let axis {
                params.append(axis.rawValue)
            }
            if let inset {
                params.append(inset.description)
            }
            return "view(\(params.joined(separator: " ")))"

        case .global(let global):
            return global.description
        }
    }
}
