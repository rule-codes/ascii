extension ASCII {

    public enum Decimal {}
}

extension ASCII.Decimal {

    @inlinable
    public static func code(_ value: UInt8) -> ASCII.Code? {
        guard value <= 9 else { return nil }
        return digit(value)
    }

    @inlinable
    public static func value(_ code: ASCII.Code) -> UInt8? {
        let digit = code.underlying &- 0x30
        return digit <= 9 ? digit : nil
    }

    @inlinable
    internal static func digit(_ value: UInt8) -> ASCII.Code {
        ASCII.Code(truncating: 0x30 &+ value)
    }
}

extension ASCII.Decimal {

    @inlinable
    public static func serialize<
        T: FixedWidthInteger,
        Buffer: RangeReplaceableCollection
    >(
        _ value: T,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        _serialize(value) { code in
            buffer.append(code.byte)
        }
    }

    @inlinable
    public static func serialize<
        T: FixedWidthInteger,
        Buffer: RangeReplaceableCollection
    >(
        _ value: T,
        into buffer: inout Buffer
    ) where Buffer.Element == ASCII.Code {
        _serialize(value) { code in
            buffer.append(code)
        }
    }

    @usableFromInline
    internal static func _serialize<T: FixedWidthInteger>(
        _ value: T,
        append: (ASCII.Code) -> Void
    ) {
        if value < 0 {
            append(.hyphen)
        }
        _write(value.magnitude, append: append)
    }

    private static func _write<Magnitude: FixedWidthInteger & UnsignedInteger>(
        _ magnitude: Magnitude,
        append: (ASCII.Code) -> Void
    ) {
        guard magnitude > UInt64.max else {
            _write(UInt64(truncatingIfNeeded: magnitude), digits: 1, append: append)
            return
        }
        let (rest, group) = magnitude.quotientAndRemainder(
            dividingBy: Magnitude(truncatingIfNeeded: 10_000_000_000_000_000_000 as UInt64)
        )
        _write(rest, append: append)
        _write(UInt64(truncatingIfNeeded: group), digits: 19, append: append)
    }

    private static func _write(_ group: UInt64, digits: Int, append: (ASCII.Code) -> Void) {
        var rest = group
        var packed: UInt128 = 0
        var count = 0
        while rest > 0 || count < digits {
            packed = packed << 4 | UInt128(truncatingIfNeeded: rest % 10)
            rest /= 10
            count += 1
        }
        while count > 0 {
            append(digit(UInt8(truncatingIfNeeded: packed & 0xF)))
            packed >>= 4
            count -= 1
        }
    }
}
