public import W3C_CSS_Shared
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.FontFace {
    public enum FontStyle: CustomStringConvertible, Hashable, Sendable {

        case normal

        case italic

        case oblique(Int? = nil)

        case obliqueRange(Int, Int)
    }
}

extension W3C.CSS.FontFace.FontStyle {
    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .italic:
            return "italic"

        case .oblique(let angle):
            if let angle {
                return "oblique \(angle)deg"
            }
            return "oblique"

        case .obliqueRange(let min, let max):
            return "oblique \(min)deg \(max)deg"
        }
    }
}
