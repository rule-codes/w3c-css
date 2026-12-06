public import W3C_CSS_Shared
public import W3C_CSS_Values

extension W3C.CSS {
    public enum Transition: Property {

        case config(Configuration)

        /// Several transitions in one declaration, separated by commas.
        case list([Configuration])

        case global(Global)

        public init(
            property: W3C.CSS.TransitionProperty = .all,
            duration: W3C.CSS.Time = .zero,
            timingFunction: W3C.CSS.TransitionTimingFunction = .ease,
            delay: W3C.CSS.Time? = nil,
            behavior: W3C.CSS.TransitionBehavior? = nil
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
}

extension W3C.CSS.Transition.Configuration: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ configuration: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        W3C.CSS.TransitionProperty.serialize(configuration.property, into: &buffer)
        W3C.CSS.Serialization.append(" ", into: &buffer)
        W3C.CSS.Time.serialize(configuration.duration, into: &buffer)
        W3C.CSS.Serialization.append(" ", into: &buffer)
        W3C.CSS.TransitionTimingFunction.serialize(configuration.timingFunction, into: &buffer)
        if let delay = configuration.delay {
            W3C.CSS.Serialization.append(" ", into: &buffer)
            W3C.CSS.Time.serialize(delay, into: &buffer)
        }
        if let behavior = configuration.behavior {
            W3C.CSS.Serialization.append(" ", into: &buffer)
            W3C.CSS.TransitionBehavior.serialize(behavior, into: &buffer)
        }
    }
}

extension W3C.CSS.Transition.Configuration {
    public var description: String { String(self) }
}

extension W3C.CSS.Transition: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ transition: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch transition {
        case .config(let configuration): Configuration.serialize(configuration, into: &buffer)
        case .list(let configurations): W3C.CSS.Serialization.append(configurations, separator: ",", into: &buffer)
        case .global(let global): W3C.CSS.Global.serialize(global, into: &buffer)
        }
    }
}

extension W3C.CSS.Transition: CustomStringConvertible {
    public var description: String { String(self) }
}

extension W3C.CSS.Transition {

    public static func all(
        duration: W3C.CSS.Time,
        timingFunction: W3C.CSS.TransitionTimingFunction = .ease,
        delay: W3C.CSS.Time? = nil,
        behavior: W3C.CSS.TransitionBehavior? = nil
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
        duration: W3C.CSS.Time,
        timingFunction: W3C.CSS.TransitionTimingFunction = .ease,
        delay: W3C.CSS.Time? = nil,
        behavior: W3C.CSS.TransitionBehavior? = nil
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
