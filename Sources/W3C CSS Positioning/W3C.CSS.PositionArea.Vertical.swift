public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS.PositionArea {
    public enum Vertical {

        case top

        case bottom

        case center

        case spanTop

        case spanBottom

        case yStart

        case yEnd

        case spanAll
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
