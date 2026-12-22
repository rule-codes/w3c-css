public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS.PositionArea {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Horizontal {

        case left

        case right

        case center

        case spanLeft

        case spanRight

        case xStart

        case xEnd

        case spanAll
    }
}

extension W3C.CSS.PositionArea.Horizontal {

    var physical: W3C.CSS.PositionArea.Physical {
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

extension W3C.CSS.PositionArea.Horizontal: Swift.Sendable {}
