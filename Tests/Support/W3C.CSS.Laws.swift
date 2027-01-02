public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Pseudo_Classes
public import W3C_CSS_Pseudo_Elements
public import W3C_CSS_Syntax
public import W3C_CSS_Values

extension W3C.CSS {

    public enum Laws {}
}

extension W3C.CSS.Laws {

    @inlinable
    public static func substitution<S: W3C.CSS.SubstitutionConvertible & Equatable>(
        _ first: W3C.CSS.Substitution,
        _ second: W3C.CSS.Substitution,
        as _: S.Type
    ) -> Bool {
        (S.substitution(first) == S.substitution(second)) == (first == second)
    }

    @inlinable
    public static func global<S: W3C.CSS.GlobalConvertible & Equatable>(
        _ first: W3C.CSS.Global,
        _ second: W3C.CSS.Global,
        as _: S.Type
    ) -> Bool {
        (S.global(first) == S.global(second)) == (first == second)
    }

    @inlinable
    public static func baseline<S: W3C.CSS.BaselinePositionConvertible & Equatable>(
        _ first: W3C.CSS.BaselinePosition,
        _ second: W3C.CSS.BaselinePosition,
        as _: S.Type
    ) -> Bool {
        (S.baseline(first) == S.baseline(second)) == (first == second)
    }

    @inlinable
    public static func position<S: W3C.CSS.SelfPositionConvertible & Equatable>(
        _ first: W3C.CSS.SelfPosition,
        _ second: W3C.CSS.SelfPosition,
        overflow: W3C.CSS.OverflowPosition?,
        as _: S.Type
    ) -> Bool {
        (S.position(overflow, first) == S.position(overflow, second)) == (first == second)
    }

    @inlinable
    public static func declaration<P: W3C.CSS.Property>(_ property: P) -> Bool {
        let declaration = property.declaration
        return declaration.name == W3C.CSS.Declaration(property).name
            && declaration.value == property.description
    }

    @inlinable
    public static func calc<S: W3C.CSS.CalculationConvertible & Equatable>(
        _ first: W3C.CSS.Calculation,
        _ second: W3C.CSS.Calculation,
        as _: S.Type
    ) -> Bool {
        (S.calc(first) == S.calc(second)) == (first == second)
    }

    @inlinable
    public static func percentage<S: W3C.CSS.PercentageConvertible & Equatable>(
        _ first: W3C.CSS.Percentage,
        _ second: W3C.CSS.Percentage,
        as _: S.Type
    ) -> Bool {
        (S.percentage(first) == S.percentage(second)) == (first == second)
    }

    @inlinable
    public static func number<S: W3C.CSS.NumberConvertible & Equatable>(
        _ first: W3C.CSS.Number,
        _ second: W3C.CSS.Number,
        as _: S.Type
    ) -> Bool {
        (S.number(first) == S.number(second)) == (first == second)
    }

    @inlinable
    public static func angle<S: W3C.CSS.AngleConvertible & Equatable>(
        _ first: W3C.CSS.Angle,
        _ second: W3C.CSS.Angle,
        as _: S.Type
    ) -> Bool {
        (S.angle(first) == S.angle(second)) == (first == second)
    }

    @inlinable
    public static func lineStyle<S: W3C.CSS.LineStyleConvertible & Equatable>(
        _ first: W3C.CSS.LineStyle,
        _ second: W3C.CSS.LineStyle,
        as _: S.Type
    ) -> Bool {
        (S.lineStyle(first) == S.lineStyle(second)) == (first == second)
    }

    @inlinable
    public static func color<S: W3C.CSS.ColorConvertible & Equatable>(
        _ first: W3C.CSS.Color,
        _ second: W3C.CSS.Color,
        as _: S.Type
    ) -> Bool {
        (S.color(first) == S.color(second)) == (first == second)
    }

    @inlinable
    public static func anchor<S: W3C.CSS.AnchorConvertible & Equatable>(
        _ first: W3C.CSS.Anchor,
        _ second: W3C.CSS.Anchor,
        as _: S.Type
    ) -> Bool {
        (S.anchor(first) == S.anchor(second)) == (first == second)
    }

    @inlinable
    public static func anchorSize<S: W3C.CSS.AnchorSizeConvertible & Equatable>(
        _ first: W3C.CSS.Anchor.Size,
        _ second: W3C.CSS.Anchor.Size,
        as _: S.Type
    ) -> Bool {
        (S.anchorSize(first) == S.anchorSize(second)) == (first == second)
    }

    @inlinable
    public static func length<S: W3C.CSS.LengthConvertible & Equatable>(
        _ first: Double,
        _ second: Double,
        _ unit: W3C.CSS.Length.Unit,
        as _: S.Type
    ) -> Bool {
        (S.length(.length(first, unit)) == S.length(.length(second, unit))) == (first == second)
    }

    @inlinable
    public static func lengthPercentage<S: W3C.CSS.LengthPercentageConvertible & Equatable>(
        _ length: W3C.CSS.Length,
        _ percentage: W3C.CSS.Percentage,
        as _: S.Type
    ) -> Bool {
        S.length(length) == S.lengthPercentage(.length(length))
            && S.percentage(percentage) == S.lengthPercentage(.percentage(percentage))
    }

    @inlinable
    public static func equality<R: W3C.CSS.AtRule>(_ first: R, _ second: R) -> Bool {
        first != second || first.rawValue == second.rawValue
    }

    @inlinable
    public static func descriptors<R: W3C.CSS.DescriptorRule>(
        _ rule: R,
        _ descriptors: [W3C.CSS.Declaration]
    ) -> Bool {
        var written = rule
        written.descriptors = descriptors
        return written.descriptors == descriptors
    }

    @inlinable
    public static func element<E: W3C.CSS.PseudoElement>(_ element: E) -> Bool {
        element.description.hasPrefix("::" + E.name)
    }

    @inlinable
    public static func matching<C: W3C.CSS.PseudoClass>(_ pseudoClass: C) -> Bool {
        let description = pseudoClass.description
        return description.hasPrefix(":") && !description.hasPrefix("::")
    }
}
