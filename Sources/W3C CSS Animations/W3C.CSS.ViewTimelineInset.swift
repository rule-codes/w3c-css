public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum ViewTimelineInset: Property {

        case single(ViewTimelineInsetValue)

        case double(ViewTimelineInsetValue, ViewTimelineInsetValue)

        case global(Global)
    }
}

extension W3C.CSS.ViewTimelineInset {
    public static let property: String = "view-timeline-inset"
}

extension W3C.CSS.ViewTimelineInsetValue: CustomStringConvertible {

    public var description: String {
        switch self {
        case .auto:
            return "auto"

        case .length(let length):
            return length.description

        case .percentage(let percentage):
            return percentage.description
        }
    }
}

extension W3C.CSS.ViewTimelineInset: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let value):
            return value.description

        case .double(let start, let end):
            return "\(start) \(end)"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.ViewTimelineInset: W3C.CSS.LengthConvertible {
    public static func length(_ length: W3C.CSS.Length) -> W3C.CSS.ViewTimelineInset {
        .single(.length(length))
    }
}

extension W3C.CSS.ViewTimelineInset {

    public static func auto() -> Self {
        return .single(.auto)
    }
}
