public import W3C_CSS
import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS.Page {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Size: Hashable, Sendable {

        case a3
        case a4
        case a5
        case b4
        case b5

        case letter
        case legal
        case ledger

        case auto

        case custom(width: W3C.CSS.LengthPercentage, height: W3C.CSS.LengthPercentage)
    }
}

extension W3C.CSS.Page.Size: CustomStringConvertible {
    public var rawValue: String {
        description
    }

    public var description: String {
        switch self {
        case .a3, .a4, .a5, .b4, .b5, .letter, .legal, .ledger, .auto:
            return rawValueEnum

        case .custom(let width, let height):
            return "\(width) \(height)"
        }
    }

    private var rawValueEnum: String {
        switch self {
        case .a3: return "A3"
        case .a4: return "A4"
        case .a5: return "A5"
        case .b4: return "B4"
        case .b5: return "B5"
        case .letter: return "letter"
        case .legal: return "legal"
        case .ledger: return "ledger"
        case .auto: return "auto"
        case .custom: return ""
        }
    }
}
