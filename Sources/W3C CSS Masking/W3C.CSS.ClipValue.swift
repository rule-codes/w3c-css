public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum ClipValue: Hashable, LengthConvertible {

        case length(Length)

        case auto
    }
}
