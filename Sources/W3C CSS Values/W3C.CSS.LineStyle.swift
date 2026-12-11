public import W3C
public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum LineStyle: String, Sendable, Hashable, CaseIterable {

        case none

        case hidden

        case dotted

        case dashed

        case solid

        case double

        case groove

        case ridge

        case inset

        case outset
    }
}

extension W3C.CSS.LineStyle: CustomStringConvertible {

    public var description: String {
        return rawValue
    }
}

extension W3C.CSS.LineStyle {

    public var is3D: Bool {
        switch self {
        case .groove, .ridge, .inset, .outset:
            return true

        default:
            return false
        }
    }

    public var isVisible: Bool {
        switch self {
        case .none, .hidden:
            return false

        default:
            return true
        }
    }

    public var opposite3D: W3C.CSS.LineStyle? {
        switch self {
        case .groove: return .ridge
        case .ridge: return .groove
        case .inset: return .outset
        case .outset: return .inset
        default: return nil
        }
    }
}
