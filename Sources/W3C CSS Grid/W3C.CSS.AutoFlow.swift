public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public struct AutoFlow: Sendable, Hashable, CustomStringConvertible {

        let direction: AutoFlowDirection

        let density: AutoFlowDensity

        let trackSize: GridTrackSize?
    }
}
