public import W3C_CSS_Shared

extension W3C.CSS.BorderImageSlice {
    /// Whether the middle part of the image is kept: the `fill` keyword keeps it, and without it the middle is discarded.
    public enum Middle: Sendable, Hashable {

        case discarded

        case fill
    }
}
