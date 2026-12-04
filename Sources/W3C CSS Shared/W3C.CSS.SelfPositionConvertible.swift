extension W3C.CSS {
    public protocol SelfPositionConvertible {
        static func position(_: OverflowPosition?, _: SelfPosition) -> Self
    }
}
