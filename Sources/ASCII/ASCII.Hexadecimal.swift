public import Byte

extension ASCII {

    public enum Hexadecimal {}
}

extension ASCII.Hexadecimal {

    @inlinable
    public static func code(_ value: UInt8, `case`: ASCII.Case = .upper) -> ASCII.Code? {
        value < 16 ? digit(value, case: `case`) : nil
    }

    @inlinable
    public static func codes(_ byte: UInt8, `case`: ASCII.Case = .upper) -> (high: ASCII.Code, low: ASCII.Code) {
        (high: digit(byte >> 4, case: `case`), low: digit(byte & 0x0F, case: `case`))
    }

    @inlinable
    package static func digit(_ value: UInt8, `case`: ASCII.Case) -> ASCII.Code {
        guard value >= 10 else {
            return ASCII.Code(truncating: ASCII.Character.Graphic.`0` &+ value)
        }
        let first =
            switch `case` {
            case .upper: ASCII.Character.Graphic.A
            case .lower: ASCII.Character.Graphic.a
            }
        return ASCII.Code(truncating: first &+ value &- 10)
    }
}

extension ASCII.Hexadecimal {

    @inlinable
    public static func value(_ code: ASCII.Code) -> UInt8? {
        value(code.byte)
    }
}

extension ASCII.Hexadecimal {

    @inlinable
    public static func codes(_ byte: Byte, `case`: ASCII.Case = .upper) -> (high: ASCII.Code, low: ASCII.Code) {
        codes(byte.bitPattern, case: `case`)
    }

    @inlinable
    public static func value(_ byte: Byte) -> UInt8? {
        let digit = byte.bitPattern &- 0x30
        guard digit > 9 else { return digit }
        let letter = (byte.bitPattern | 0x20) &- 0x61
        return letter < 6 ? letter &+ 10 : nil
    }
}
