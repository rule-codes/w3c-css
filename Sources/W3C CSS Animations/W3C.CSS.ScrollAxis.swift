public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum ScrollAxis: String, Hashable, CaseIterable {

        case block

        case inline

        case x

        case y
    }
}
