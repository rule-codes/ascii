import Testing

@testable import ASCII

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
            ASCII::ASCII.Code.htab.underlying, ASCII::ASCII.Code.lf.underlying,
            ASCII::ASCII.Code.cr.underlying, ASCII::ASCII.Code.sp.underlying,
        ])
        func `Whitespace bytes are recognized`(byte: UInt8) {
            #expect(ASCII::ASCII.Code(byte).isWhitespace)
        }

        @Test(arguments: Array(ASCII::ASCII.Code.0.underlying...ASCII::ASCII.Code.9.underlying))
        func `Digit bytes are recognized`(byte: UInt8) {
            #expect(ASCII::ASCII.Code(byte).isDigit)
        }

        @Test(arguments: Array(ASCII::ASCII.Code.A.underlying...ASCII::ASCII.Code.Z.underlying))
        func `Uppercase letters are recognized`(byte: UInt8) {
            #expect(ASCII::ASCII.Code(byte).isUppercase)
            #expect(ASCII::ASCII.Code(byte).isLetter)
        }

        @Test(arguments: Array(ASCII::ASCII.Code.a.underlying...ASCII::ASCII.Code.z.underlying))
        func `Lowercase letters are recognized`(byte: UInt8) {
            #expect(ASCII::ASCII.Code(byte).isLowercase)
            #expect(ASCII::ASCII.Code(byte).isLetter)
        }

        @Test(
            arguments: Array(ASCII::ASCII.Code.nul.underlying...ASCII::ASCII.Code.us.underlying) + [
                ASCII::ASCII.Code.del.underlying
            ]
        )
        func `Control characters are recognized`(byte: UInt8) {
            #expect(ASCII::ASCII.Code(byte).isControl)
        }

        @Test(
            arguments: Array(ASCII::ASCII.Code.sp.underlying...ASCII::ASCII.Code.tilde.underlying)
        )
        func `Printable characters are recognized`(byte: UInt8) {
            #expect(ASCII::ASCII.Code(byte).isPrintable)
        }

        @Test(
            arguments: Array(
                ASCII::ASCII.Code.exclamationPoint.underlying...ASCII::ASCII.Code.tilde.underlying
            )
        )
        func `Visible characters are recognized`(byte: UInt8) {
            #expect(ASCII::ASCII.Code(byte).isVisible)
        }

        @Test(arguments: Array("!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~".utf8))
        func `Punctuation is every visible character that is not a letter or a digit`(byte: UInt8) {
            #expect(ASCII::ASCII.Code(byte).isPunctuation)
        }

        @Test(arguments: [
            ASCII::ASCII.Code.sp.underlying, ASCII::ASCII.Code.a.underlying, ASCII::ASCII.Code.Z.underlying,
            ASCII::ASCII.Code.0.underlying, ASCII::ASCII.Code.del.underlying, 0x80,
        ])
        func `Spaces, letters, digits, controls and non-ASCII bytes are not punctuation`(byte: UInt8) {
            #expect(!ASCII::ASCII.Classification.isPunctuation(byte))
        }

        @Test
        func `A cursor reads the upcoming code without consuming it and advances past it`() {
            var input = [Byte](utf8: "#a")[...]
            let first = input.upcoming()
            #expect(first == .numberSign)
            #expect(input.count == 2)
            let mismatch = input.advance(past: .a)
            #expect(!mismatch)
            let match = input.advance(past: .numberSign)
            #expect(match)
            let second = input.upcoming()
            #expect(second == .a)
        }

        @Test
        func `A non-ASCII byte has no upcoming code`() {
            var input = [Byte](bitPatterns: [0xC3, 0xA9])[...]
            #expect(input.upcoming() == nil)
            #expect(input.count == 2)
        }
    }
}
