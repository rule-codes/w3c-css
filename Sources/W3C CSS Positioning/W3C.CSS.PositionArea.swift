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
            return "\(v.rawValue) \(h.rawValue)"

        case .logical(let v, let h):
            return "\(v.rawValue) \(h.rawValue)"

        case .selfLogical(let v, let h):
            return "\(v.rawValue) \(h.rawValue)"

        case .startEnd(let v, let h):
            return "\(v.rawValue) \(h.rawValue)"

        case .selfStartEnd(let v, let h):
            return "\(v.rawValue) \(h.rawValue)"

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

extension W3C.CSS.PositionArea.Vertical {

    fileprivate var physical: W3C.CSS.PositionArea.Physical {
        switch self {
        case .top: return .top
        case .bottom: return .bottom
        case .center: return .center
        case .spanTop: return .spanTop
        case .spanBottom: return .spanBottom
        case .yStart: return .yStart
        case .yEnd: return .yEnd
        case .spanAll: return .spanAll
        }
    }
}

extension W3C.CSS.PositionArea.Horizontal {

    fileprivate var physical: W3C.CSS.PositionArea.Physical {
        switch self {
        case .left: return .left
        case .right: return .right
        case .center: return .center
        case .spanLeft: return .spanLeft
        case .spanRight: return .spanRight
        case .xStart: return .xStart
        case .xEnd: return .xEnd
        case .spanAll: return .spanAll
        }
    }
}
