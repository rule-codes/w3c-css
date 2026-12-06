public import Cardinal
public import W3C_CSS_Easing
public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum TransitionTimingFunction: Property {

        case list([EasingFunction])

        case global(Global)

        public init(_ function: EasingFunction) {
            self = .list([function])
        }

        public init(_ functions: [EasingFunction]) {
            self = .list(functions)
        }

        public init(_ functions: EasingFunction...) {
            self = .list(functions)
        }
    }
}

extension W3C.CSS.TransitionTimingFunction {
    public static let property: String = "transition-timing-function"

    public var description: String { String(self) }
}

extension W3C.CSS.TransitionTimingFunction: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ function: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        switch function {
        case .list(let functions): W3C.CSS.Serialization.append(functions, separator: ", ", into: &buffer)
        case .global(let global): W3C.CSS.Global.serialize(global, into: &buffer)
        }
    }
}

extension W3C.CSS.TransitionTimingFunction {

    public static var ease: W3C.CSS.TransitionTimingFunction {
        .init(.ease)
    }

    public static var linear: W3C.CSS.TransitionTimingFunction {
        .init(.linear)
    }

    public static var easeIn: W3C.CSS.TransitionTimingFunction {
        .init(.easeIn)
    }

    public static var easeOut: W3C.CSS.TransitionTimingFunction {
        .init(.easeOut)
    }

    public static var easeInOut: W3C.CSS.TransitionTimingFunction {
        .init(.easeInOut)
    }

    public static var stepStart: W3C.CSS.TransitionTimingFunction {
        .init(.stepStart)
    }

    public static var stepEnd: W3C.CSS.TransitionTimingFunction {
        .init(.stepEnd)
    }

    public static func cubicBezier(
        x1: Double,
        y1: Double,
        x2: Double,
        y2: Double
    ) -> W3C.CSS.TransitionTimingFunction {
        .init(W3C.CSS.EasingFunction.cubicBezier(x1, y1, x2, y2))
    }

    public static func steps(count: Cardinal, position: W3C.CSS.StepPosition = .end) -> W3C.CSS.TransitionTimingFunction {
        .init(W3C.CSS.EasingFunction.steps(Int(clamping: count), position))
    }

    @available(*, deprecated, message: "rewrite: steps(count: Cardinal(UInt(clamping: $0)), position: $1)")
    @_disfavoredOverload
    public static func steps(count: some BinaryInteger, position: W3C.CSS.StepPosition = .end) -> W3C.CSS.TransitionTimingFunction {
        .init(W3C.CSS.EasingFunction.steps(Int(count), position))
    }
}
