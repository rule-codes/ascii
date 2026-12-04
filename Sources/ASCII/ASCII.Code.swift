public import Byte

extension ASCII {

    @frozen
    public struct Code {

        public let underlying: UInt8

        @inlinable
        public init(_ underlying: consuming UInt8) {
            self.underlying = underlying
        }
    }
}

extension ASCII.Code {
    @inlinable
    public func callAsFunction(case: ASCII.Case) -> UInt8 {
        ASCII.Case.Conversion.convert(self, to: `case`).underlying
    }
}

extension ASCII.Code {

    @inlinable
    public var byte: Byte { Byte(bitPattern: underlying) }

    @inlinable
    public init(_ byte: Byte) throws(Self.Error) {
        guard byte.bitPattern < 0x80 else { throw .notASCII(byte: byte) }
        self.init(byte.bitPattern)
    }

    @inlinable
    public init(unchecked byte: Byte) {
        self.init(byte.bitPattern)
    }
}

extension ASCII.Code {

    @inlinable
    public static var zero: ASCII.Code { ASCII.Code(unchecked: Byte(bitPattern: 0x00)) }

    @inlinable
    public static var max: ASCII.Code { ASCII.Code(unchecked: Byte(bitPattern: 0x7F)) }
}

extension ASCII.Code {

    @inlinable
    public static func & (lhs: ASCII.Code, rhs: ASCII.Code) -> ASCII.Code {
        ASCII.Code(unchecked: Byte(bitPattern: lhs.underlying & rhs.underlying))
    }

    @inlinable
    public static func | (lhs: ASCII.Code, rhs: ASCII.Code) -> ASCII.Code {
        ASCII.Code(unchecked: Byte(bitPattern: lhs.underlying | rhs.underlying))
    }

    @inlinable
    public static func ^ (lhs: ASCII.Code, rhs: ASCII.Code) -> ASCII.Code {
        ASCII.Code(unchecked: Byte(bitPattern: lhs.underlying ^ rhs.underlying))
    }

    @inlinable
    public static func &= (lhs: inout ASCII.Code, rhs: ASCII.Code) {
        lhs = lhs & rhs
    }

    @inlinable
    public static func |= (lhs: inout ASCII.Code, rhs: ASCII.Code) {
        lhs = lhs | rhs
    }

    @inlinable
    public static func ^= (lhs: inout ASCII.Code, rhs: ASCII.Code) {
        lhs = lhs ^ rhs
    }
}

extension ASCII.Code {

    @_transparent
    public var isASCII: Bool {
        ASCII.Validation.isASCII(underlying)
    }

    @_transparent
    public var isWhitespace: Bool {
        ASCII.Classification.isWhitespace(underlying)
    }

    @_transparent
    public var isControl: Bool {
        ASCII.Classification.isControl(underlying)
    }

    @_transparent
    public var isVisible: Bool {
        ASCII.Classification.isVisible(underlying)
    }

    @_transparent
    public var isPrintable: Bool {
        ASCII.Classification.isPrintable(underlying)
    }

    @_transparent
    public var isDigit: Bool {
        ASCII.Classification.isDigit(underlying)
    }

    @_transparent
    public var isHexDigit: Bool {
        ASCII.Classification.isHexDigit(underlying)
    }

    @_transparent
    public var isLetter: Bool {
        ASCII.Classification.isLetter(underlying)
    }

    @_transparent
    public var isAlphanumeric: Bool {
        ASCII.Classification.isAlphanumeric(underlying)
    }

    @_transparent
    public var isUppercase: Bool {
        ASCII.Classification.isUppercase(underlying)
    }

    @_transparent
    public var isLowercase: Bool {
        ASCII.Classification.isLowercase(underlying)
    }

    @_transparent
    public func lowercased() -> ASCII.Code {
        ASCII.Case.Conversion.convert(self, to: .lower)
    }

    @_transparent
    public func uppercased() -> ASCII.Code {
        ASCII.Case.Conversion.convert(self, to: .upper)
    }
}

extension ASCII.Code {

    public static var nul: ASCII.Code { ASCII.Code(0x00) }

    public static var soh: ASCII.Code { ASCII.Code(0x01) }

    public static var stx: ASCII.Code { ASCII.Code(0x02) }

    public static var etx: ASCII.Code { ASCII.Code(0x03) }

    public static var eot: ASCII.Code { ASCII.Code(0x04) }

    public static var enq: ASCII.Code { ASCII.Code(0x05) }

    public static var ack: ASCII.Code { ASCII.Code(0x06) }

    public static var bel: ASCII.Code { ASCII.Code(0x07) }

    public static var bs: ASCII.Code { ASCII.Code(0x08) }

    public static var htab: ASCII.Code { ASCII.Code(0x09) }

    public static var tab: ASCII.Code { ASCII.Code(0x09) }

    public static var lf: ASCII.Code { ASCII.Code(0x0A) }

    public static var newline: ASCII.Code { ASCII.Code(0x0A) }

    public static var vtab: ASCII.Code { ASCII.Code(0x0B) }

    public static var ff: ASCII.Code { ASCII.Code(0x0C) }

    public static var cr: ASCII.Code { ASCII.Code(0x0D) }

    public static var so: ASCII.Code { ASCII.Code(0x0E) }

    public static var si: ASCII.Code { ASCII.Code(0x0F) }

    public static var dle: ASCII.Code { ASCII.Code(0x10) }

    public static var dc1: ASCII.Code { ASCII.Code(0x11) }

    public static var dc2: ASCII.Code { ASCII.Code(0x12) }

    public static var dc3: ASCII.Code { ASCII.Code(0x13) }

    public static var dc4: ASCII.Code { ASCII.Code(0x14) }

    public static var nak: ASCII.Code { ASCII.Code(0x15) }

    public static var syn: ASCII.Code { ASCII.Code(0x16) }

    public static var etb: ASCII.Code { ASCII.Code(0x17) }

    public static var can: ASCII.Code { ASCII.Code(0x18) }

    public static var em: ASCII.Code { ASCII.Code(0x19) }

    public static var sub: ASCII.Code { ASCII.Code(0x1A) }

    public static var esc: ASCII.Code { ASCII.Code(0x1B) }

    public static var fs: ASCII.Code { ASCII.Code(0x1C) }

    public static var gs: ASCII.Code { ASCII.Code(0x1D) }

    public static var rs: ASCII.Code { ASCII.Code(0x1E) }

    public static var us: ASCII.Code { ASCII.Code(0x1F) }

    public static var del: ASCII.Code { ASCII.Code(0x7F) }
}

extension ASCII.Code {

    public static var sp: ASCII.Code { ASCII.Code(0x20) }

    public static var space: ASCII.Code { ASCII.Code(0x20) }
}

extension ASCII.Code {

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x21 in INCITS 4-1986.
    public static var exclamationPoint: ASCII.Code { ASCII.Code(0x21) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0021 in ISO/IEC 10646, EXCLAMATION MARK.
    public static var exclamationMark: ASCII.Code { ASCII.Code(0x21) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0022 in ISO/IEC 10646, QUOTATION MARK.
    public static var quotationMark: ASCII.Code { ASCII.Code(0x22) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "quotationMark")
    public static var doubleQuote: ASCII.Code { quotationMark }

    public static var dquote: ASCII.Code { ASCII.Code(0x22) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0023 in ISO/IEC 10646, NUMBER SIGN.
    public static var numberSign: ASCII.Code { ASCII.Code(0x23) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0024 in ISO/IEC 10646, DOLLAR SIGN.
    public static var dollarSign: ASCII.Code { ASCII.Code(0x24) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0025 in ISO/IEC 10646, PERCENT SIGN.
    public static var percentSign: ASCII.Code { ASCII.Code(0x25) }

    public static var ampersand: ASCII.Code { ASCII.Code(0x26) }

    public static var apostrophe: ASCII.Code { ASCII.Code(0x27) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0028 in ISO/IEC 10646, LEFT PARENTHESIS.
    public static var leftParenthesis: ASCII.Code { ASCII.Code(0x28) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0029 in ISO/IEC 10646, RIGHT PARENTHESIS.
    public static var rightParenthesis: ASCII.Code { ASCII.Code(0x29) }

    public static var asterisk: ASCII.Code { ASCII.Code(0x2A) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+002B in ISO/IEC 10646, PLUS SIGN.
    public static var plusSign: ASCII.Code { ASCII.Code(0x2B) }

    public static var plus: ASCII.Code { ASCII.Code(0x2B) }

    public static var comma: ASCII.Code { ASCII.Code(0x2C) }

    public static var hyphen: ASCII.Code { ASCII.Code(0x2D) }

    public static var period: ASCII.Code { ASCII.Code(0x2E) }

    public static var slant: ASCII.Code { ASCII.Code(0x2F) }

    public static var solidus: ASCII.Code { ASCII.Code(0x2F) }

    public static var slash: ASCII.Code { ASCII.Code(0x2F) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "slash")
    public static var forwardSlash: ASCII.Code { slash }

}

extension ASCII.Code {

    public static var `0`: ASCII.Code { ASCII.Code(0x30) }

    public static var `1`: ASCII.Code { ASCII.Code(0x31) }

    public static var `2`: ASCII.Code { ASCII.Code(0x32) }

    public static var `3`: ASCII.Code { ASCII.Code(0x33) }

    public static var `4`: ASCII.Code { ASCII.Code(0x34) }

    public static var `5`: ASCII.Code { ASCII.Code(0x35) }

    public static var `6`: ASCII.Code { ASCII.Code(0x36) }

    public static var `7`: ASCII.Code { ASCII.Code(0x37) }

    public static var `8`: ASCII.Code { ASCII.Code(0x38) }

    public static var `9`: ASCII.Code { ASCII.Code(0x39) }
}

extension ASCII.Code {

    public static var colon: ASCII.Code { ASCII.Code(0x3A) }

    public static var semicolon: ASCII.Code { ASCII.Code(0x3B) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+003C in ISO/IEC 10646, LESS-THAN SIGN.
    public static var lessThanSign: ASCII.Code { ASCII.Code(0x3C) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "lessThanSign")
    public static var lessThan: ASCII.Code { lessThanSign }

    public static var lt: ASCII.Code { ASCII.Code(0x3C) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+003D in ISO/IEC 10646, EQUALS SIGN.
    public static var equalsSign: ASCII.Code { ASCII.Code(0x3D) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+003E in ISO/IEC 10646, GREATER-THAN SIGN.
    public static var greaterThanSign: ASCII.Code { ASCII.Code(0x3E) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "greaterThanSign")
    public static var greaterThan: ASCII.Code { greaterThanSign }

    public static var gt: ASCII.Code { ASCII.Code(0x3E) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+003F in ISO/IEC 10646, QUESTION MARK.
    public static var questionMark: ASCII.Code { ASCII.Code(0x3F) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0040 in ISO/IEC 10646, COMMERCIAL AT.
    public static var commercialAt: ASCII.Code { ASCII.Code(0x40) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "commercialAt")
    public static var atSign: ASCII.Code { commercialAt }

    public static var at: ASCII.Code { ASCII.Code(0x40) }

}

extension ASCII.Code {

    public static var A: ASCII.Code { ASCII.Code(0x41) }

    public static var B: ASCII.Code { ASCII.Code(0x42) }

    public static var C: ASCII.Code { ASCII.Code(0x43) }

    public static var D: ASCII.Code { ASCII.Code(0x44) }

    public static var E: ASCII.Code { ASCII.Code(0x45) }

    public static var F: ASCII.Code { ASCII.Code(0x46) }

    public static var G: ASCII.Code { ASCII.Code(0x47) }

    public static var H: ASCII.Code { ASCII.Code(0x48) }

    public static var I: ASCII.Code { ASCII.Code(0x49) }

    public static var J: ASCII.Code { ASCII.Code(0x4A) }

    public static var K: ASCII.Code { ASCII.Code(0x4B) }

    public static var L: ASCII.Code { ASCII.Code(0x4C) }

    public static var M: ASCII.Code { ASCII.Code(0x4D) }

    public static var N: ASCII.Code { ASCII.Code(0x4E) }

    public static var O: ASCII.Code { ASCII.Code(0x4F) }

    public static var P: ASCII.Code { ASCII.Code(0x50) }

    public static var Q: ASCII.Code { ASCII.Code(0x51) }

    public static var R: ASCII.Code { ASCII.Code(0x52) }

    public static var S: ASCII.Code { ASCII.Code(0x53) }

    public static var T: ASCII.Code { ASCII.Code(0x54) }

    public static var U: ASCII.Code { ASCII.Code(0x55) }

    public static var V: ASCII.Code { ASCII.Code(0x56) }

    public static var W: ASCII.Code { ASCII.Code(0x57) }

    public static var X: ASCII.Code { ASCII.Code(0x58) }

    public static var Y: ASCII.Code { ASCII.Code(0x59) }

    public static var Z: ASCII.Code { ASCII.Code(0x5A) }
}

extension ASCII.Code {

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x5B in INCITS 4-1986.
    public static var leftBracket: ASCII.Code { ASCII.Code(0x5B) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005B in ISO/IEC 10646, LEFT SQUARE BRACKET.
    public static var leftSquareBracket: ASCII.Code { ASCII.Code(0x5B) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x5C in INCITS 4-1986.
    public static var reverseSlant: ASCII.Code { ASCII.Code(0x5C) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005C in ISO/IEC 10646, REVERSE SOLIDUS.
    public static var reverseSolidus: ASCII.Code { ASCII.Code(0x5C) }

    public static var backslash: ASCII.Code { ASCII.Code(0x5C) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x5D in INCITS 4-1986.
    public static var rightBracket: ASCII.Code { ASCII.Code(0x5D) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005D in ISO/IEC 10646, RIGHT SQUARE BRACKET.
    public static var rightSquareBracket: ASCII.Code { ASCII.Code(0x5D) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005E in ISO/IEC 10646, CIRCUMFLEX ACCENT.
    public static var circumflexAccent: ASCII.Code { ASCII.Code(0x5E) }

    public static var circumflex: ASCII.Code { ASCII.Code(0x5E) }

    public static var underline: ASCII.Code { ASCII.Code(0x5F) }

    public static var underscore: ASCII.Code { ASCII.Code(0x5F) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005F in ISO/IEC 10646, LOW LINE.
    public static var lowLine: ASCII.Code { ASCII.Code(0x5F) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x60 in INCITS 4-1986.
    public static var leftSingleQuotationMark: ASCII.Code { ASCII.Code(0x60) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0060 in ISO/IEC 10646, GRAVE ACCENT.
    public static var graveAccent: ASCII.Code { ASCII.Code(0x60) }

    public static var backtick: ASCII.Code { ASCII.Code(0x60) }
}

extension ASCII.Code {

    public static var a: ASCII.Code { ASCII.Code(0x61) }

    public static var b: ASCII.Code { ASCII.Code(0x62) }

    public static var c: ASCII.Code { ASCII.Code(0x63) }

    public static var d: ASCII.Code { ASCII.Code(0x64) }

    public static var e: ASCII.Code { ASCII.Code(0x65) }

    public static var f: ASCII.Code { ASCII.Code(0x66) }

    public static var g: ASCII.Code { ASCII.Code(0x67) }

    public static var h: ASCII.Code { ASCII.Code(0x68) }

    public static var i: ASCII.Code { ASCII.Code(0x69) }

    public static var j: ASCII.Code { ASCII.Code(0x6A) }

    public static var k: ASCII.Code { ASCII.Code(0x6B) }

    public static var l: ASCII.Code { ASCII.Code(0x6C) }

    public static var m: ASCII.Code { ASCII.Code(0x6D) }

    public static var n: ASCII.Code { ASCII.Code(0x6E) }

    public static var o: ASCII.Code { ASCII.Code(0x6F) }

    public static var p: ASCII.Code { ASCII.Code(0x70) }

    public static var q: ASCII.Code { ASCII.Code(0x71) }

    public static var r: ASCII.Code { ASCII.Code(0x72) }

    public static var s: ASCII.Code { ASCII.Code(0x73) }

    public static var t: ASCII.Code { ASCII.Code(0x74) }

    public static var u: ASCII.Code { ASCII.Code(0x75) }

    public static var v: ASCII.Code { ASCII.Code(0x76) }

    public static var w: ASCII.Code { ASCII.Code(0x77) }

    public static var x: ASCII.Code { ASCII.Code(0x78) }

    public static var y: ASCII.Code { ASCII.Code(0x79) }

    public static var z: ASCII.Code { ASCII.Code(0x7A) }
}

extension ASCII.Code {

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x7B in INCITS 4-1986.
    public static var leftBrace: ASCII.Code { ASCII.Code(0x7B) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+007B in ISO/IEC 10646, LEFT CURLY BRACKET.
    public static var leftCurlyBracket: ASCII.Code { ASCII.Code(0x7B) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+007C in ISO/IEC 10646, VERTICAL LINE.
    public static var verticalLine: ASCII.Code { ASCII.Code(0x7C) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x7D in INCITS 4-1986.
    public static var rightBrace: ASCII.Code { ASCII.Code(0x7D) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+007D in ISO/IEC 10646, RIGHT CURLY BRACKET.
    public static var rightCurlyBracket: ASCII.Code { ASCII.Code(0x7D) }

    public static var tilde: ASCII.Code { ASCII.Code(0x7E) }
}

extension ASCII.Code: Swift.Comparable {

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.underlying < rhs.underlying
    }
}

extension ASCII.Code: Swift.Equatable {

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.underlying == rhs.underlying
    }
}

extension ASCII.Code: Swift.ExpressibleByIntegerLiteral {

    @_disfavoredOverload
    @inlinable
    public init(integerLiteral value: UInt8.IntegerLiteralType) {
        let u = UInt8(integerLiteral: value)
        precondition(
            u < 0x80,
            "ASCII.Code integer literal must be in 0x00...0x7F (got 0x\(String(u, radix: 16)))"
        )
        self.init(unchecked: Byte(bitPattern: u))
    }
}

extension ASCII.Code: Swift.Hashable {

    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(underlying)
    }
}
