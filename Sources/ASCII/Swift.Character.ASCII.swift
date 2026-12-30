public import Byte

extension Swift.Character.ASCII {

    @inlinable
    public static func unchecked(_ byte: Byte) -> Character {
        Character(UnicodeScalar(byte.bitPattern))
    }

    @inlinable
    public func callAsFunction() -> Character? {
        character.isASCII ? character : nil
    }

    @inlinable
    public func callAsFunction(case: ASCII::ASCII.Case) -> Character {
        guard character.utf8.count == 1, let byte = character.asciiValue else { return character }
        let converted = ASCII.Case.Conversion.convert(ASCII.Code(truncating: byte), to: `case`)
        return Character(UnicodeScalar(converted.underlying))
    }

    @_transparent
    public var isWhitespace: Bool {
        guard let value = character.asciiValue else { return false }
        return ASCII::ASCII.Classification.isWhitespace(value)
    }

    @_transparent
    public var isDigit: Bool {
        guard let value = character.asciiValue else { return false }
        return ASCII::ASCII.Classification.isDigit(value)
    }

    @_transparent
    public var isLetter: Bool {
        guard let value = character.asciiValue else { return false }
        return ASCII::ASCII.Classification.isLetter(value)
    }

    @inlinable
    public var isAlphanumeric: Bool {
        guard let value = character.asciiValue else { return false }
        return ASCII::ASCII.Classification.isAlphanumeric(value)
    }

    @inlinable
    public var isHexDigit: Bool {
        guard let value = character.asciiValue else { return false }
        return ASCII::ASCII.Classification.isHexDigit(value)
    }

    @_transparent
    public var isUppercase: Bool {
        guard let value = character.asciiValue else { return false }
        return ASCII::ASCII.Classification.isUppercase(value)
    }

    @_transparent
    public var isLowercase: Bool {
        guard let value = character.asciiValue else { return false }
        return ASCII::ASCII.Classification.isLowercase(value)
    }
}

extension Swift.Character {

    public static var ascii: ASCII.Type {
        ASCII.self
    }

    public var ascii: ASCII {
        ASCII(character: self)
    }

    public struct ASCII {

        public let character: Character
    }
}

extension Swift.Character {

    @inlinable
    public init?(ascii byte: Byte) {
        guard byte.bitPattern <= 0x7F else { return nil }
        self.init(UnicodeScalar(byte.bitPattern))
    }
}

extension Swift.Character.ASCII: Swift.Sendable {}
extension Swift.Character.ASCII: Swift.Equatable {}
extension Swift.Character.ASCII: Swift.Hashable {}
