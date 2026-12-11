public import ASCII

extension W3C.CSS {
    @frozen public enum Serialization {}
}

extension W3C.CSS.Serialization {

    @inlinable
    public static func append<Buffer: RangeReplaceableCollection>(
        _ text: String,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: text.utf8.lazy.map(Byte.init(bitPattern:)))
    }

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

    @inlinable
    public static func append<Integer: FixedWidthInteger, Buffer: RangeReplaceableCollection>(
        _ value: Integer,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        ASCII.Decimal.serialize(value, into: &buffer)
    }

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
