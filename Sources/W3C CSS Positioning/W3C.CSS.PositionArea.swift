public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum PositionArea: Property {

        case none

        case physical(Physical, Physical)

        case logical(Logical, Logical)

        case selfLogical(SelfLogical, SelfLogical)

        case startEnd(StartEnd, StartEnd)

        case selfStartEnd(SelfStartEnd, SelfStartEnd)

        case single(AreaKeyword)

        case global(Global)
    }
}

extension W3C.CSS.PositionArea {
    public static let property: String = "position-area"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .physical(let v, let h):
            return W3C.CSS.Serialization.joined([v, h], separator: " ") { physical in physical.rawValue }

        case .logical(let v, let h):
            return W3C.CSS.Serialization.joined([v, h], separator: " ") { logical in logical.rawValue }

        case .selfLogical(let v, let h):
            return W3C.CSS.Serialization.joined([v, h], separator: " ") { selfLogical in selfLogical.rawValue }

        case .startEnd(let v, let h):
            return W3C.CSS.Serialization.joined([v, h], separator: " ") { startEnd in startEnd.rawValue }

        case .selfStartEnd(let v, let h):
            return W3C.CSS.Serialization.joined([v, h], separator: " ") { selfStartEnd in selfStartEnd.rawValue }

        case .single(let keyword):
            return keyword.rawValue

        case .global(let global):
            return global.description
        }
    }

    public static func vertical(_ vertical: Vertical, _ horizontal: Horizontal) -> W3C.CSS.PositionArea {
        .physical(vertical.physical, horizontal.physical)
    }

}
