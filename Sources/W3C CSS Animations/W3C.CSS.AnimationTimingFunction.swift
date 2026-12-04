public import Cardinal
public import W3C_CSS_Easing
public import W3C_CSS_Shared
import W3C_CSS_Values

extension W3C.CSS {
    public enum AnimationTimingFunction: Property {

        case function(EasingFunction)

        case global(Global)
    }
}

extension W3C.CSS.AnimationTimingFunction {
    public static let property: String = "animation-timing-function"
}

extension W3C.CSS.AnimationTimingFunction {

    public static let linear = W3C.CSS.AnimationTimingFunction.function(.linear)

    public static let ease = W3C.CSS.AnimationTimingFunction.function(.ease)

    public static let easeIn = W3C.CSS.AnimationTimingFunction.function(.easeIn)

    public static let easeOut = W3C.CSS.AnimationTimingFunction.function(.easeOut)

    public static let easeInOut = W3C.CSS.AnimationTimingFunction.function(.easeInOut)

    public static let stepStart = W3C.CSS.AnimationTimingFunction.function(.stepStart)

    public static let stepEnd = W3C.CSS.AnimationTimingFunction.function(.stepEnd)

    public static func cubicBezier(
        _ x1: Double,
        _ y1: Double,
        _ x2: Double,
        _ y2: Double
    ) -> W3C.CSS.AnimationTimingFunction {
        return .function(.cubicBezier(x1, y1, x2, y2))
    }

    public static func steps(
        _ count: Cardinal,
        _ position: W3C.CSS.StepPosition? = nil
    ) -> W3C.CSS.AnimationTimingFunction {
        return .function(.steps(Int(clamping: count), position))
    }

    @available(*, deprecated, message: "rewrite: steps(Cardinal(UInt(clamping: $0)), $1)")
    @_disfavoredOverload
    public static func steps(
        _ count: some BinaryInteger,
        _ position: W3C.CSS.StepPosition? = nil
    ) -> W3C.CSS.AnimationTimingFunction {
        return .function(.steps(Int(count), position))
    }
}

extension W3C.CSS.AnimationTimingFunction: CustomStringConvertible {

    public var description: String {
        switch self {
        case .function(let function):
            return function.description

        case .global(let global):
            return global.description
        }
    }
}
