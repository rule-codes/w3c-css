public import W3C_CSS

extension W3C.CSS.Length {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Unit: String, Sendable {

        case px

        case em

        case rem

        case vw

        case vh

        case vmin

        case vmax

        case cm

        case mm

        case `in`

        case pt

        case pc

        case ex

        case ch

        case lh

        case q

        case cap

        case ic

        case rlh
        case dvw
        case dvh
        case svw
        case svh
        case lvw
        case lvh
    }
}
