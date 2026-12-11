public import W3C_CSS
import W3C_CSS_Easing
import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: the values of a CSS property; later CSS levels add values
    public enum Animation: Property {

        case single(AnimationProperties)

        case multiple([AnimationProperties])

        case none

        case global(Global)

        public init(_ properties: AnimationProperty...) {
            self =
                if properties.isEmpty {
                    .none
                } else {
                    .single(AnimationProperties(properties: properties))
                }
        }
    }
}

extension W3C.CSS.Animation {
    public static let property: String = "animation"
}

extension W3C.CSS.Animation {

    public static func name(_ name: W3C.CSSOM.String) -> W3C.CSS.Animation {
        return .single(W3C.CSS.AnimationProperties(properties: [.name(.keyframes(.string(name)))]))
    }
}

extension W3C.CSS.Animation: CustomStringConvertible {

    public var description: String {
        switch self {
        case .single(let properties):
            return properties.description

        case .multiple(let animations):
            return W3C.CSS.Serialization.joined(animations, separator: ", ")

        case .none:
            return "none"

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.AnimationProperties: CustomStringConvertible {

    public var description: String {
        var components: [String] = []

        if let duration {
            components.append(duration.description)
        }

        if let timingFunction {
            components.append(timingFunction.description)
        }

        if let delay {
            components.append(delay.description)
        }

        if let iterationCount {
            components.append(iterationCount.description)
        }

        if let direction {
            components.append(direction.description)
        }

        if let fillMode {
            components.append(fillMode.description)
        }

        if let playState {
            components.append(playState.description)
        }

        if let name {
            components.append(name.description)
        }

        return components.isEmpty ? "none" : components.joined(separator: " ")
    }
}
