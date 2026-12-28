import ASCII
import Byte
import Testing

@Suite
struct `ASCII.Classification Tests` {
    @Test
    func `a sequence is all of a class only when each code is in it`() {
        let digits: [ASCII.Code] = [.`1`, .`2`]
        let letters: [ASCII.Code] = [.a, .B]
        let blanks: [ASCII.Code] = [.sp, .htab]
        let controls: [ASCII.Code] = [.nul, .del]
        #expect(ASCII.Classification.isAllDigits(digits))
        #expect(!ASCII.Classification.isAllDigits(letters))
        #expect(ASCII.Classification.isAllLetters(letters))
        #expect(!ASCII.Classification.isAllLetters(digits))
        #expect(ASCII.Classification.isAllAlphanumeric(digits + letters))
        #expect(!ASCII.Classification.isAllAlphanumeric(blanks))
        #expect(ASCII.Classification.isAllWhitespace(blanks))
        #expect(!ASCII.Classification.isAllWhitespace(letters))
        #expect(ASCII.Classification.isAllControl(controls))
        #expect(!ASCII.Classification.isAllControl(letters))
        #expect(ASCII.Classification.isAllVisible(letters))
        #expect(!ASCII.Classification.isAllVisible(blanks))
        #expect(ASCII.Classification.isAllPrintable(letters + [.sp]))
        #expect(!ASCII.Classification.isAllPrintable(controls))
    }

    @Test
    func `a sequence has one letter case when no code has the other`() {
        let lower: [ASCII.Code] = [.a, .`1`]
        let upper: [ASCII.Code] = [.A, .`1`]
        #expect(ASCII.Classification.isAllLowercase(lower))
        #expect(!ASCII.Classification.isAllLowercase(upper))
        #expect(ASCII.Classification.isAllUppercase(upper))
        #expect(!ASCII.Classification.isAllUppercase(lower))
    }

    @Test
    func `each byte is in exactly the classes the standard gives it`() {
        for byte in UInt8.min...UInt8.max {
            let isDigit = "0123456789".utf8.contains(byte)
            let isUppercase = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".utf8.contains(byte)
            let isLowercase = "abcdefghijklmnopqrstuvwxyz".utf8.contains(byte)
            let isHexDigit = "0123456789ABCDEFabcdef".utf8.contains(byte)
            let isPunctuation = "!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~".utf8.contains(byte)
            let isVisible = isDigit || isUppercase || isLowercase || isPunctuation
            #expect(ASCII.Classification.isDigit(byte) == isDigit)
            #expect(ASCII.Classification.isUppercase(byte) == isUppercase)
            #expect(ASCII.Classification.isLowercase(byte) == isLowercase)
            #expect(ASCII.Classification.isLetter(byte) == (isUppercase || isLowercase))
            #expect(ASCII.Classification.isAlphanumeric(byte) == (isDigit || isUppercase || isLowercase))
            #expect(ASCII.Classification.isHexDigit(byte) == isHexDigit)
            #expect(ASCII.Classification.isPunctuation(byte) == isPunctuation)
            #expect(ASCII.Classification.isVisible(byte) == isVisible)
            #expect(ASCII.Classification.isPrintable(byte) == (isVisible || byte == 0x20))
            #expect(ASCII.Classification.isWhitespace(byte) == " \t\n\r".utf8.contains(byte))
            #expect(ASCII.Classification.isControl(byte) == (byte < 0x20 || byte == 0x7F))
        }
    }
    @Test
    func `a hex digit is found among other codes`() {
        #expect(ASCII.Classification.hasHexDigit([ASCII.Code.z, .F]))
        #expect(!ASCII.Classification.hasHexDigit([ASCII.Code.z, .G]))
    }

    @Test
    func `an octet is in the classes of its value`() {
        for value in UInt8.min...UInt8.max {
            let byte = Byte(bitPattern: value)
            #expect(ASCII.Classification.isWhitespace(byte) == ASCII.Classification.isWhitespace(value))
            #expect(ASCII.Classification.isControl(byte) == ASCII.Classification.isControl(value))
            #expect(ASCII.Classification.isVisible(byte) == ASCII.Classification.isVisible(value))
            #expect(ASCII.Classification.isPrintable(byte) == ASCII.Classification.isPrintable(value))
            #expect(ASCII.Classification.isDigit(byte) == ASCII.Classification.isDigit(value))
            #expect(ASCII.Classification.isHexDigit(byte) == ASCII.Classification.isHexDigit(value))
            #expect(ASCII.Classification.isLetter(byte) == ASCII.Classification.isLetter(value))
            #expect(ASCII.Classification.isUppercase(byte) == ASCII.Classification.isUppercase(value))
            #expect(ASCII.Classification.isLowercase(byte) == ASCII.Classification.isLowercase(value))
            #expect(ASCII.Classification.isAlphanumeric(byte) == ASCII.Classification.isAlphanumeric(value))
            #expect(ASCII.Classification.isPunctuation(byte) == ASCII.Classification.isPunctuation(value))
        }
    }
}
