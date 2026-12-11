public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum CounterIncrement: Property {

        case none

        case counter(W3C.CSSOM.CustomIdent)

        case counterWithValue(W3C.CSSOM.CustomIdent, Int)

        case counters([Counter])

        case global(Global)
    }
}

extension W3C.CSS.CounterIncrement {
    public static let property: String = "counter-increment"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .counter(let name):
            return name.description

        case .counterWithValue(let name, let value):
            return "\(name) \(value)"

        case .counters(let counters):
            return W3C.CSS.Serialization.joined(counters, separator: " ") { counter in
                guard let value = counter.value else {
                    return counter.name.description
                }
                return "\(counter.name) \(value)"
            }

        case .global(let value):
            return value.description
        }
    }
}
