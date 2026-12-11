extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum Global: Sendable, Hashable {

        case inherit

        case initial

        case revert

        case revertLayer

        case unset

        case substitution(W3C.CSS.Substitution)
    }
}

extension W3C.CSS.Global {
    public static let keywords: [W3C.CSS.Global] = [.inherit, .initial, .revert, .revertLayer, .unset]
}

extension W3C.CSS.Global: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ global: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch global {
        case .inherit: W3C.CSS.Serialization.append("inherit", into: &buffer)
        case .initial: W3C.CSS.Serialization.append("initial", into: &buffer)
        case .revert: W3C.CSS.Serialization.append("revert", into: &buffer)
        case .revertLayer: W3C.CSS.Serialization.append("revert-layer", into: &buffer)
        case .unset: W3C.CSS.Serialization.append("unset", into: &buffer)
        case .substitution(let substitution): W3C.CSS.Substitution.serialize(substitution, into: &buffer)
        }
    }
}

extension W3C.CSS.Global: CustomStringConvertible {
    public var description: String {
        switch self {
        case .inherit: "inherit"
        case .initial: "initial"
        case .revert: "revert"
        case .revertLayer: "revert-layer"
        case .unset: "unset"
        case .substitution(let substitution): substitution.description
        }
    }
}
