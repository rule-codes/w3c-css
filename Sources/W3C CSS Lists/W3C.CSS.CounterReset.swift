public import W3C_CSS

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum CounterReset: Property {

        case none

        case counter(W3C.CSSOM.CustomIdent)

        case counterWithValue(W3C.CSSOM.CustomIdent, Int)

        case reversedCounter(W3C.CSSOM.CustomIdent)

        case reversedCounterWithValue(W3C.CSSOM.CustomIdent, Int)

        case counters([Counter])

        case global(Global)
    }
}

extension W3C.CSS.CounterReset {
    public static let property: String = "counter-reset"

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .counter(let name):
            return name.description

        case .counterWithValue(let name, let value):
            return "\(name) \(value)"

        case .reversedCounter(let name):
            return "reversed(\(name))"

        case .reversedCounterWithValue(let name, let value):
            return "reversed(\(name)) \(value)"

        case .counters(let counters):
            return W3C.CSS.Serialization.joined(counters, separator: " ") { counter in
                let nameStr =
                    counter.reversed ? "reversed(\(counter.name))" : counter.name.description
                guard let value = counter.value else {
                    return nameStr
                }
                return "\(nameStr) \(value)"
            }

        case .global(let value):
            return value.description
        }
    }
}
