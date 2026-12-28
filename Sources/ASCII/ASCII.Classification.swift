public import Byte

extension ASCII {

    public enum Classification {}
}

extension ASCII.Classification {

    @_transparent
    public static func isWhitespace(_ byte: UInt8) -> Bool {
        byte == 0x20 || byte == 0x09 || byte == 0x0A || byte == 0x0D
    }

    @_transparent
    public static func isControl(_ byte: UInt8) -> Bool {
        byte <= 0x1F || byte == 0x7F
    }

    @_transparent
    public static func isVisible(_ byte: UInt8) -> Bool {
        byte >= 0x21 && byte <= 0x7E
    }

    @_transparent
    public static func isPrintable(_ byte: UInt8) -> Bool {
        byte >= 0x20 && byte <= 0x7E
    }

    @_transparent
    public static func isDigit(_ byte: UInt8) -> Bool {
        (byte &- 0x30) < 10
    }

    @_transparent
    public static func isHexDigit(_ byte: UInt8) -> Bool {
        isDigit(byte) || ((byte | 0x20) &- 0x61) < 6
    }

    @_transparent
    public static func isLetter(_ byte: UInt8) -> Bool {
        (byte &- 0x41) < 26 || (byte &- 0x61) < 26
    }

    @_transparent
    public static func isUppercase(_ byte: UInt8) -> Bool {
        (byte &- 0x41) < 26
    }

    @_transparent
    public static func isLowercase(_ byte: UInt8) -> Bool {
        (byte &- 0x61) < 26
    }

    @_transparent
    public static func isAlphanumeric(_ byte: UInt8) -> Bool {
        isDigit(byte) || isLetter(byte)
    }

    @_transparent
    public static func isPunctuation(_ byte: UInt8) -> Bool {
        isVisible(byte) && !isAlphanumeric(byte)
    }
}

extension ASCII.Classification {

    @_transparent
    public static func isWhitespace(_ byte: Byte) -> Bool {
        isWhitespace(byte.bitPattern)
    }

    @_transparent
    public static func isControl(_ byte: Byte) -> Bool {
        isControl(byte.bitPattern)
    }

    @_transparent
    public static func isVisible(_ byte: Byte) -> Bool {
        isVisible(byte.bitPattern)
    }

    @_transparent
    public static func isPrintable(_ byte: Byte) -> Bool {
        isPrintable(byte.bitPattern)
    }

    @_transparent
    public static func isDigit(_ byte: Byte) -> Bool {
        isDigit(byte.bitPattern)
    }

    @_transparent
    public static func isHexDigit(_ byte: Byte) -> Bool {
        isHexDigit(byte.bitPattern)
    }

    @_transparent
    public static func isLetter(_ byte: Byte) -> Bool {
        isLetter(byte.bitPattern)
    }

    @_transparent
    public static func isUppercase(_ byte: Byte) -> Bool {
        isUppercase(byte.bitPattern)
    }

    @_transparent
    public static func isLowercase(_ byte: Byte) -> Bool {
        isLowercase(byte.bitPattern)
    }

    @_transparent
    public static func isAlphanumeric(_ byte: Byte) -> Bool {
        isAlphanumeric(byte.bitPattern)
    }

    @_transparent
    public static func isPunctuation(_ byte: Byte) -> Bool {
        isPunctuation(byte.bitPattern)
    }
}

extension ASCII.Classification {

    @inlinable
    public static func isAllWhitespace<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        bytes.allSatisfy { Self.isWhitespace($0.underlying) }
    }

    @inlinable
    public static func isAllDigits<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        bytes.allSatisfy { Self.isDigit($0.underlying) }
    }

    @inlinable
    public static func isAllLetters<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        bytes.allSatisfy { Self.isLetter($0.underlying) }
    }

    @inlinable
    public static func isAllAlphanumeric<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        bytes.allSatisfy { Self.isAlphanumeric($0.underlying) }
    }

    @inlinable
    public static func isAllControl<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        bytes.allSatisfy { Self.isControl($0.underlying) }
    }

    @inlinable
    public static func isAllVisible<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        bytes.allSatisfy { Self.isVisible($0.underlying) }
    }

    @inlinable
    public static func isAllPrintable<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        bytes.allSatisfy { Self.isPrintable($0.underlying) }
    }

    @inlinable
    public static func isAllLowercase<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        !bytes.contains { Self.isUppercase($0.underlying) }
    }

    @inlinable
    public static func isAllUppercase<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        !bytes.contains { Self.isLowercase($0.underlying) }
    }

    @inlinable
    public static func hasHexDigit<Bytes: Swift.Sequence>(_ bytes: Bytes) -> Bool
    where Bytes.Element == ASCII.Code {
        bytes.contains { Self.isHexDigit($0.underlying) }
    }

}
