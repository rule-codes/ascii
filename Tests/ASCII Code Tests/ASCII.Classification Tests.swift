import ASCII_Code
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
    func `a sequence of codes holds no code outside ASCII`() {
        let codes: [ASCII.Code] = [.nul, .max]
        #expect(!ASCII.Classification.hasNonASCII(codes))
    }

    @Test
    func `a hex digit is found among other codes`() {
        #expect(ASCII.Classification.hasHexDigit([ASCII.Code.z, .F]))
        #expect(!ASCII.Classification.hasHexDigit([ASCII.Code.z, .G]))
    }
}
