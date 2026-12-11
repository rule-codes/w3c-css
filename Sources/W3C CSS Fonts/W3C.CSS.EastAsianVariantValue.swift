public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum EastAsianVariantValue: String, Sendable, Hashable, CaseIterable {

        case ruby

        case jis78

        case jis83

        case jis90

        case jis04

        case simplified

        case traditional

        case fullWidth = "full-width"

        case proportionalWidth = "proportional-width"
    }
}
