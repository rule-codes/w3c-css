import Product_Macro
public import W3C_CSS
public import W3C_CSS_Easing
public import W3C_CSS_Values

extension W3C.CSS {
    // UNFROZEN: a record of parts; later CSS levels add parts
    @Memberwise
    public struct AnimationProperties: Sendable, Hashable {

        public var name: AnimationName? = nil

        public var duration: Time? = nil

        public var timingFunction: EasingFunction? = nil

        public var delay: Time? = nil

        public var iterationCount: AnimationIterationCount? = nil

        public var direction: AnimationDirection? = nil

        public var fillMode: AnimationFillMode? = nil

        public var playState: AnimationPlayState? = nil

        public init(properties: [AnimationProperty]) {
            for property in properties {
                switch property {
                case .name(let value): name = value
                case .duration(let value): duration = value
                case .timingFunction(let value): timingFunction = value
                case .delay(let value): delay = value
                case .iterationCount(let value): iterationCount = value
                case .direction(let value): direction = value
                case .fillMode(let value): fillMode = value
                case .playState(let value): playState = value
                }
            }
        }
    }
}
