import Product_Macro
public import W3C_CSS
public import W3C_CSS_Values

extension W3C.CSS.Transition {
    // UNFROZEN: a record of parts; later CSS levels add parts
    @Memberwise
    public struct Configuration: Sendable, Hashable, CustomStringConvertible {

        public let property: W3C.CSS.TransitionProperty

        public let duration: W3C.CSS.Time

        public let timingFunction: W3C.CSS.TransitionTimingFunction

        @Default(nil) public let delay: W3C.CSS.Time?

        @Default(nil) public let behavior: W3C.CSS.TransitionBehavior?
    }
}
