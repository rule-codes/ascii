import ASCII_Code
import Testing

@Suite
struct `ASCII.Hexadecimal Tests` {
    @Test
    func `a value and its digit convert both ways in each case`() {
        #expect(ASCII.Hexadecimal.code(9) == .`9`)
        #expect(ASCII.Hexadecimal.code(10) == .A)
        #expect(ASCII.Hexadecimal.code(15, case: .lower) == .f)
        #expect(ASCII.Hexadecimal.code(16) == nil)
        #expect(ASCII.Hexadecimal.value(.`7`) == 7)
        #expect(ASCII.Hexadecimal.value(.B) == 11)
        #expect(ASCII.Hexadecimal.value(.e) == 14)
        #expect(ASCII.Hexadecimal.value(.g) == nil)
    }
}
