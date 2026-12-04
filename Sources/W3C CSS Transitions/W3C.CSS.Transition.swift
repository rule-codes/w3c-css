public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum Transition: Property {

        case config(Configuration)

        /// Several transitions in one declaration, separated by commas.
        case list([Configuration])

        case global(Global)

        public init(
            property: Property = .all,
            duration: Time = .zero,
            timingFunction: TimingFunction = .ease,
            delay: Time? = nil,
            behavior: Behavior? = nil
        ) {
            self = .config(
                Configuration(
                    property: property,
                    duration: duration,
                    timingFunction: timingFunction,
                    delay: delay,
                    behavior: behavior
                )
            )
        }
    }
}

extension W3C.CSS.Transition {
    public static let property: String = "transition"

    public typealias Property = W3C.CSS.TransitionProperty

    public typealias TimingFunction = W3C.CSS.TransitionTimingFunction

    public typealias Behavior = W3C.CSS.TransitionBehavior

    public typealias Time = W3C.CSS.Time

}

extension W3C.CSS.Transition.Configuration {
    public var description: String {
        var result = [property.description, duration.description, timingFunction.description]

        if let delay {
            result.append(delay.description)
        }

        if let behavior {
            result.append(behavior.description)
        }

        return result.joined(separator: " ")
    }
}

extension W3C.CSS.Transition: CustomStringConvertible {

    public var description: String {
        switch self {
        case .config(let config):
            return config.description

        case .list(let configurations):
            return configurations.map(\.description).joined(separator: ",")

        case .global(let global):
            return global.description
        }
    }
}

extension W3C.CSS.Transition {

    public static func all(
        duration: Time,
        timingFunction: TimingFunction = .ease,
        delay: Time? = nil,
        behavior: Behavior? = nil
    ) -> W3C.CSS.Transition {
        .config(
            Configuration(
                property: .all,
                duration: duration,
                timingFunction: timingFunction,
                delay: delay,
                behavior: behavior
            )
        )
    }

    /// No property transitions.
    public static let none: W3C.CSS.Transition = .config(
        Configuration(
            property: .none,
            duration: .zero,
            timingFunction: .ease
        )
    )

    public static func custom(
        _ propertyName: W3C.CSS.Declaration.Name,
        duration: Time,
        timingFunction: TimingFunction = .ease,
        delay: Time? = nil,
        behavior: Behavior? = nil
    ) -> W3C.CSS.Transition {
        .config(
            Configuration(
                property: .custom(propertyName),
                duration: duration,
                timingFunction: timingFunction,
                delay: delay,
                behavior: behavior
            )
        )
    }
}

extension W3C.CSS.Transition {

    /// Several transitions in one declaration; a global value among them is left out.
    public static func list(_ transitions: W3C.CSS.Transition...) -> W3C.CSS.Transition {
        .list(
            transitions.flatMap { transition -> [Configuration] in
                switch transition {
                case .config(let configuration): [configuration]
                case .list(let configurations): configurations
                case .global: []
                }
            }
        )
    }
}
