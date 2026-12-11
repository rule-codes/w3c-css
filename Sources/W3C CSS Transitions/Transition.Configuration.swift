public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Transition {
    // UNFROZEN: a record of parts; later CSS levels add parts
    public struct Configuration: Sendable, Hashable, CustomStringConvertible {

        public let property: W3C.CSS.TransitionProperty

        public let duration: W3C.CSS.Time

        public let timingFunction: W3C.CSS.TransitionTimingFunction

        public let delay: W3C.CSS.Time?

        public let behavior: W3C.CSS.TransitionBehavior?

        public init(
            property: W3C.CSS.TransitionProperty,
            duration: W3C.CSS.Time,
            timingFunction: W3C.CSS.TransitionTimingFunction,
            delay: W3C.CSS.Time? = nil,
            behavior: W3C.CSS.TransitionBehavior? = nil
        ) {
            self.property = property
            self.duration = duration
            self.timingFunction = timingFunction
            self.delay = delay
            self.behavior = behavior
        }
    }
}
