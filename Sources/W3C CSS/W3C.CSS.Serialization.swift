public import ASCII

extension W3C.CSS {
    public enum Serialization {}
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
}
