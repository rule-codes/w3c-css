extension W3C.CSS {
    // UNFROZEN: a list of CSS keywords or forms; later CSS levels add to it
    public enum SelfPosition: String, Sendable, Hashable, CaseIterable {

        case center

        case start

        case end

        case selfStart = "self-start"

        case selfEnd = "self-end"

        case flexStart = "flex-start"

        case flexEnd = "flex-end"

    }
}

extension W3C.CSS.SelfPosition {

    public static let allPositions: [W3C.CSS.SelfPosition] = [
        .center, .start, .end, .selfStart, .selfEnd, .flexStart, .flexEnd,
    ]
}

extension W3C.CSS.SelfPosition: CustomStringConvertible {

    public var description: String {
        rawValue
    }
}

extension W3C.CSS.SelfPositionConvertible {

    public static var center: Self { .center() }

    public static func center(_ value: W3C.CSS.OverflowPosition? = nil) -> Self {
        return .position(value, .center)
    }

    public static var start: Self { .start() }

    public static func start(_ value: W3C.CSS.OverflowPosition? = nil) -> Self {
        return .position(value, .start)
    }

    public static var end: Self { .end() }

    public static func end(_ value: W3C.CSS.OverflowPosition? = nil) -> Self {
        return .position(value, .end)
    }

    public static var selfStart: Self { .selfStart() }

    public static func selfStart(_ value: W3C.CSS.OverflowPosition? = nil) -> Self {
        return .position(value, .selfStart)
    }

    public static var selfEnd: Self { .selfEnd() }

    public static func selfEnd(_ value: W3C.CSS.OverflowPosition? = nil) -> Self {
        return .position(value, .selfEnd)
    }

    public static var flexStart: Self { .flexStart() }

    public static func flexStart(_ value: W3C.CSS.OverflowPosition? = nil) -> Self {
        return .position(value, .flexStart)
    }

    public static var flexEnd: Self { .flexEnd() }

    public static func flexEnd(_ value: W3C.CSS.OverflowPosition? = nil) -> Self {
        return .position(value, .flexEnd)
    }

    public static func safe(_ position: W3C.CSS.SelfPosition) -> Self {
        return .position(.safe, position)
    }

    public static func unsafe(_ position: W3C.CSS.SelfPosition) -> Self {
        return .position(.unsafe, position)
    }
}
