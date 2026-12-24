import Testing

@testable import ASCII_Code

enum `ASCII.Code+Classification Tests` {}

extension `ASCII.Code+Classification Tests` {
    @Suite
    struct `ASCII Code classification` {
    }
}

extension `ASCII.Code+Classification Tests`.`ASCII Code classification` {
    @Suite
    struct `Byte predicates classify ASCII character values` {
        @Test(arguments: [
            ASCII_Code::ASCII.Code.htab.underlying, ASCII_Code::ASCII.Code.lf.underlying,
            ASCII_Code::ASCII.Code.cr.underlying, ASCII_Code::ASCII.Code.sp.underlying,
        ])
        func `Whitespace bytes are recognized`(byte: UInt8) {
            #expect(ASCII_Code::ASCII.Code(byte).isWhitespace)
        }

        @Test(arguments: Array(ASCII_Code::ASCII.Code.0.underlying...ASCII_Code::ASCII.Code.9.underlying))
        func `Digit bytes are recognized`(byte: UInt8) {
            #expect(ASCII_Code::ASCII.Code(byte).isDigit)
        }

        @Test(arguments: Array(ASCII_Code::ASCII.Code.A.underlying...ASCII_Code::ASCII.Code.Z.underlying))
        func `Uppercase letters are recognized`(byte: UInt8) {
            #expect(ASCII_Code::ASCII.Code(byte).isUppercase)
            #expect(ASCII_Code::ASCII.Code(byte).isLetter)
        }

        @Test(arguments: Array(ASCII_Code::ASCII.Code.a.underlying...ASCII_Code::ASCII.Code.z.underlying))
        func `Lowercase letters are recognized`(byte: UInt8) {
            #expect(ASCII_Code::ASCII.Code(byte).isLowercase)
            #expect(ASCII_Code::ASCII.Code(byte).isLetter)
        }

        @Test(
            arguments: Array(ASCII_Code::ASCII.Code.nul.underlying...ASCII_Code::ASCII.Code.us.underlying) + [
                ASCII_Code::ASCII.Code.del.underlying
            ]
        )
        func `Control characters are recognized`(byte: UInt8) {
            #expect(ASCII_Code::ASCII.Code(byte).isControl)
        }

        @Test(
            arguments: Array(ASCII_Code::ASCII.Code.sp.underlying...ASCII_Code::ASCII.Code.tilde.underlying)
        )
        func `Printable characters are recognized`(byte: UInt8) {
            #expect(ASCII_Code::ASCII.Code(byte).isPrintable)
        }

        @Test(
            arguments: Array(
                ASCII_Code::ASCII.Code.exclamationPoint.underlying...ASCII_Code::ASCII.Code.tilde.underlying
            )
        )
        func `Visible characters are recognized`(byte: UInt8) {
            #expect(ASCII_Code::ASCII.Code(byte).isVisible)
        }

        @Test(arguments: Array("!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~".utf8))
        func `Punctuation is every visible character that is not a letter or a digit`(byte: UInt8) {
            #expect(ASCII_Code::ASCII.Code(byte).isPunctuation)
        }

        @Test(arguments: [
            ASCII_Code::ASCII.Code.sp.underlying, ASCII_Code::ASCII.Code.a.underlying, ASCII_Code::ASCII.Code.Z.underlying,
            ASCII_Code::ASCII.Code.0.underlying, ASCII_Code::ASCII.Code.del.underlying, 0x80,
        ])
        func `Spaces, letters, digits, controls and non-ASCII bytes are not punctuation`(byte: UInt8) {
            #expect(!ASCII_Code::ASCII.Classification.isPunctuation(byte))
        }
    }
}
