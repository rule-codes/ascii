extension ASCII {

    public enum Decimal {}
}

extension ASCII.Decimal {

    @inlinable
    public static func code(_ value: UInt8) -> ASCII.Code? {
        guard value <= 9 else { return nil }
        return ASCII.Code(ASCII.Character.Graphic.`0` + value)
    }

    @inlinable
    public static func value(_ code: ASCII.Code) -> UInt8? {
        let byte = code.underlying
        guard ASCII.Classification.isDigit(byte) else { return nil }
        return byte - ASCII.Character.Graphic.`0`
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
            buffer.append(ASCII.Code(code))
        }
    }

    @usableFromInline
    internal static func _serialize<T: FixedWidthInteger>(
        _ value: T,
        append: (UInt8) -> Void
    ) {
        if value == 0 {
            append(ASCII.Character.Graphic.`0`)
            return
        }

        if value < 0 {
            append(ASCII.Character.Graphic.hyphen)
        }
        var n = value.magnitude

        let capacity = T.bitWidth / 3 + 2
        var count = 0

        withUnsafeTemporaryAllocation(of: UInt8.self, capacity: capacity) { scratch in

            while n > 0 {
                let digit = ASCII.Character.Graphic.`0` + UInt8(n % 10)
                unsafe scratch[count] = digit
                n /= 10
                count += 1
            }

            for i in (0..<count).reversed() {
                unsafe append(scratch[i])
            }
        }
    }

}
