public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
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
            return [v, h].map { physical in physical.rawValue }.joined(separator: " ")

        case .logical(let v, let h):
            return [v, h].map { logical in logical.rawValue }.joined(separator: " ")

        case .selfLogical(let v, let h):
            return [v, h].map { selfLogical in selfLogical.rawValue }.joined(separator: " ")

        case .startEnd(let v, let h):
            return [v, h].map { startEnd in startEnd.rawValue }.joined(separator: " ")

        case .selfStartEnd(let v, let h):
            return [v, h].map { selfStartEnd in selfStartEnd.rawValue }.joined(separator: " ")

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
