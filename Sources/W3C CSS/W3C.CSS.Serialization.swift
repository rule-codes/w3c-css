public import ASCII

extension W3C.CSS {
    /// The leaves CSS text is written with: each appends UTF-8 to a buffer the caller owns and makes no
    /// allocation of its own, so a value written with them grows only that buffer.
    public enum Serialization {}
}

extension W3C.CSS.Serialization {

    /// Appends the UTF-8 of `text`, read where it lies.
    @inlinable
    public static func append<Buffer: RangeReplaceableCollection>(
        _ text: String,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: text.utf8.lazy.map(Byte.init(bitPattern:)))
    }

    /// Appends `values`, with `separator` between each two.
    @inlinable
    public static func append<Value: Binary.Serializable, Buffer: RangeReplaceableCollection>(
        _ values: [Value],
        separator: String,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        for index in values.indices {
            if index > values.startIndex { append(separator, into: &buffer) }
            Value.serialize(values[index], into: &buffer)
        }
    }

    /// Appends `value` in decimal.
    @inlinable
    public static func append<Integer: FixedWidthInteger, Buffer: RangeReplaceableCollection>(
        _ value: Integer,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        ASCII.Decimal.serialize(value, into: &buffer)
    }

    /// Appends `value` as `Formatter.Number()` writes it: the shortest decimal that reads back as `value`, with
    /// no exponent and no trailing zero.
    ///
    /// The digits are the standard library's shortest form of the magnitude, which a string holds inline up to
    /// 15 bytes; a longer one, such as that of `0.1 + 0.2`, makes one allocation. It stands in for a form of
    /// `Formatter.Number` that writes into a buffer, and goes when rule-codes/formatter#1 closes.
    @inlinable
    public static func append<Buffer: RangeReplaceableCollection>(
        _ value: Double,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        if value.isNaN {
            append("nan", into: &buffer)
            return
        }
        if value.sign == .minus { buffer.append(Byte(bitPattern: 0x2D)) }
        if value.isInfinite {
            append("inf", into: &buffer)
            return
        }
        let decimal = Decimal(value.magnitude)
        if decimal.point <= 0 {
            buffer.append(Byte(bitPattern: 0x30))
        } else {
            var start = 0
            while start < decimal.point - 1 && decimal.digit(start) == 0 { start += 1 }
            while start < decimal.point {
                buffer.append(Byte(bitPattern: 0x30 + decimal.digit(start)))
                start += 1
            }
        }
        var end = decimal.count
        while end > max(decimal.point, 0) && decimal.digit(end - 1) == 0 { end -= 1 }
        if end > decimal.point {
            buffer.append(Byte(bitPattern: 0x2E))
            var index = decimal.point
            while index < end {
                buffer.append(Byte(bitPattern: 0x30 + decimal.digit(index)))
                index += 1
            }
        }
    }
}
