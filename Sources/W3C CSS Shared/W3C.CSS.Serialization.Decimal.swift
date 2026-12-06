extension W3C.CSS.Serialization {
    /// The significant digits of a finite, non-negative double and where its decimal point stands.
    @usableFromInline
    struct Decimal {
        @usableFromInline
        var digits: InlineArray<24, UInt8>

        @usableFromInline
        var count: Int

        /// The decimal point stands after this many digits; it may lie before the first or past the last.
        @usableFromInline
        var point: Int

        /// Reads the standard library's shortest form of `magnitude`, plain (`0.3`) or scientific (`1e-07`).
        @inlinable
        init(_ magnitude: Double) {
            digits = InlineArray(repeating: 0)
            count = 0
            var integers = 0
            var exponent = 0
            var negative = false
            var fraction = false
            var scientific = false
            for unit in magnitude.description.utf8 {
                switch unit {
                case 0x30...0x39 where scientific:
                    exponent = exponent * 10 + Int(unit - 0x30)

                case 0x30...0x39 where count < 24:
                    digits[count] = unit - 0x30
                    count += 1
                    if !fraction { integers += 1 }

                case 0x2E: fraction = true
                case 0x65: scientific = true
                case 0x2D: negative = true
                default: break
                }
            }
            point = integers + (negative ? -exponent : exponent)
        }
    }
}

extension W3C.CSS.Serialization.Decimal {
    /// The digit at `index`; a position outside the significant digits is a zero.
    @inlinable
    func digit(_ index: Int) -> UInt8 {
        index >= 0 && index < count ? digits[index] : 0
    }
}
