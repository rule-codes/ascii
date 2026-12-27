extension ASCII {

    public enum Decimal {}
}

extension ASCII.Decimal {

    @inlinable
    public static func code(_ value: UInt8) -> ASCII.Code? {
        guard value <= 9 else { return nil }
        return ASCII.Code(truncating: ASCII.Character.Graphic.`0` &+ value)
    }

    @inlinable
    public static func value(_ code: ASCII.Code) -> UInt8? {
        let digit = code.underlying &- ASCII.Character.Graphic.`0`
        return digit <= 9 ? digit : nil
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
            buffer.append(Byte(bitPattern: code))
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
            buffer.append(ASCII.Code(truncating: code))
        }
    }

    @usableFromInline
    internal static func _serialize<T: FixedWidthInteger>(
        _ value: T,
        append: (UInt8) -> Void
    ) {
        if value < 0 {
            append(ASCII.Character.Graphic.hyphen)
        }
        _write(value.magnitude, append: append)
    }

    private static func _write<Magnitude: FixedWidthInteger & UnsignedInteger>(
        _ magnitude: Magnitude,
        append: (UInt8) -> Void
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

    private static func _write(_ group: UInt64, digits: Int, append: (UInt8) -> Void) {
        var rest = group
        var packed: UInt128 = 0
        var count = 0
        while rest > 0 || count < digits {
            packed = packed << 4 | UInt128(truncatingIfNeeded: rest % 10)
            rest /= 10
            count += 1
        }
        while count > 0 {
            append(ASCII.Character.Graphic.`0` &+ UInt8(truncatingIfNeeded: packed & 0xF))
            packed >>= 4
            count -= 1
        }
    }
}
