public import W3C_CSS_Shared

extension W3C.CSS {
    /// An at-rule whose block holds descriptors (CSS Syntax Level 3, section 5.4.4), in the order they were set.
    public protocol DescriptorRule: AtRule, CustomStringConvertible {
        var descriptors: [Declaration] { get set }
    }
}
