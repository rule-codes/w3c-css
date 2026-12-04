public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum TextDecorationSkip: Property {

        case value(TextDecorationSkipValue)

        case values([TextDecorationSkipValue])

        case global(Global)
    }
}
