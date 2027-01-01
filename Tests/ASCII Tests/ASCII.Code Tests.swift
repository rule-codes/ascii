import ASCII
import Byte
import Standard_Library_Extensions_Test_Support
import Testing

private let table1: [(UInt8, UInt8)] = [
    (ASCII.Code.zero.underlying, 0x00),
    (ASCII.Code.max.underlying, 0x7F),
    (ASCII.Code.nul.underlying, 0x00),
    (ASCII.Code.soh.underlying, 0x01),
    (ASCII.Code.stx.underlying, 0x02),
    (ASCII.Code.etx.underlying, 0x03),
    (ASCII.Code.eot.underlying, 0x04),
    (ASCII.Code.enq.underlying, 0x05),
    (ASCII.Code.ack.underlying, 0x06),
    (ASCII.Code.bel.underlying, 0x07),
    (ASCII.Code.bs.underlying, 0x08),
    (ASCII.Code.htab.underlying, 0x09),
    (ASCII.Code.tab.underlying, 0x09),
    (ASCII.Code.lf.underlying, 0x0A),
    (ASCII.Code.newline.underlying, 0x0A),
    (ASCII.Code.vtab.underlying, 0x0B),
    (ASCII.Code.ff.underlying, 0x0C),
    (ASCII.Code.cr.underlying, 0x0D),
    (ASCII.Code.so.underlying, 0x0E),
    (ASCII.Code.si.underlying, 0x0F),
    (ASCII.Code.dle.underlying, 0x10),
    (ASCII.Code.dc1.underlying, 0x11),
    (ASCII.Code.dc2.underlying, 0x12),
    (ASCII.Code.dc3.underlying, 0x13),
    (ASCII.Code.dc4.underlying, 0x14),
    (ASCII.Code.nak.underlying, 0x15),
    (ASCII.Code.syn.underlying, 0x16),
    (ASCII.Code.etb.underlying, 0x17),
    (ASCII.Code.can.underlying, 0x18),
    (ASCII.Code.em.underlying, 0x19),
    (ASCII.Code.sub.underlying, 0x1A),
    (ASCII.Code.esc.underlying, 0x1B),
]

private let table2: [(UInt8, UInt8)] = [
    (ASCII.Code.fs.underlying, 0x1C),
    (ASCII.Code.gs.underlying, 0x1D),
    (ASCII.Code.rs.underlying, 0x1E),
    (ASCII.Code.us.underlying, 0x1F),
    (ASCII.Code.del.underlying, 0x7F),
    (ASCII.Code.sp.underlying, 0x20),
    (ASCII.Code.space.underlying, 0x20),
    (ASCII.Code.exclamationPoint.underlying, UInt8(ascii: "!")),
    (ASCII.Code.exclamationMark.underlying, UInt8(ascii: "!")),
    (ASCII.Code.quotationMark.underlying, UInt8(ascii: "\"")),
    (ASCII.Code.dquote.underlying, UInt8(ascii: "\"")),
    (ASCII.Code.numberSign.underlying, UInt8(ascii: "#")),
    (ASCII.Code.dollarSign.underlying, UInt8(ascii: "$")),
    (ASCII.Code.percentSign.underlying, UInt8(ascii: "%")),
    (ASCII.Code.ampersand.underlying, UInt8(ascii: "&")),
    (ASCII.Code.apostrophe.underlying, UInt8(ascii: "'")),
    (ASCII.Code.leftParenthesis.underlying, UInt8(ascii: "(")),
    (ASCII.Code.rightParenthesis.underlying, UInt8(ascii: ")")),
    (ASCII.Code.asterisk.underlying, UInt8(ascii: "*")),
    (ASCII.Code.plusSign.underlying, UInt8(ascii: "+")),
    (ASCII.Code.plus.underlying, UInt8(ascii: "+")),
    (ASCII.Code.comma.underlying, UInt8(ascii: ",")),
    (ASCII.Code.hyphen.underlying, UInt8(ascii: "-")),
    (ASCII.Code.period.underlying, UInt8(ascii: ".")),
    (ASCII.Code.slant.underlying, UInt8(ascii: "/")),
    (ASCII.Code.solidus.underlying, UInt8(ascii: "/")),
    (ASCII.Code.slash.underlying, UInt8(ascii: "/")),
    (ASCII.Code.`0`.underlying, UInt8(ascii: "0")),
    (ASCII.Code.`1`.underlying, UInt8(ascii: "1")),
    (ASCII.Code.`2`.underlying, UInt8(ascii: "2")),
    (ASCII.Code.`3`.underlying, UInt8(ascii: "3")),
    (ASCII.Code.`4`.underlying, UInt8(ascii: "4")),
]

private let table3: [(UInt8, UInt8)] = [
    (ASCII.Code.`5`.underlying, UInt8(ascii: "5")),
    (ASCII.Code.`6`.underlying, UInt8(ascii: "6")),
    (ASCII.Code.`7`.underlying, UInt8(ascii: "7")),
    (ASCII.Code.`8`.underlying, UInt8(ascii: "8")),
    (ASCII.Code.`9`.underlying, UInt8(ascii: "9")),
    (ASCII.Code.colon.underlying, UInt8(ascii: ":")),
    (ASCII.Code.semicolon.underlying, UInt8(ascii: ";")),
    (ASCII.Code.lessThanSign.underlying, UInt8(ascii: "<")),
    (ASCII.Code.lt.underlying, UInt8(ascii: "<")),
    (ASCII.Code.equalsSign.underlying, UInt8(ascii: "=")),
    (ASCII.Code.greaterThanSign.underlying, UInt8(ascii: ">")),
    (ASCII.Code.gt.underlying, UInt8(ascii: ">")),
    (ASCII.Code.questionMark.underlying, UInt8(ascii: "?")),
    (ASCII.Code.commercialAt.underlying, UInt8(ascii: "@")),
    (ASCII.Code.at.underlying, UInt8(ascii: "@")),
    (ASCII.Code.A.underlying, UInt8(ascii: "A")),
    (ASCII.Code.B.underlying, UInt8(ascii: "B")),
    (ASCII.Code.C.underlying, UInt8(ascii: "C")),
    (ASCII.Code.D.underlying, UInt8(ascii: "D")),
    (ASCII.Code.E.underlying, UInt8(ascii: "E")),
    (ASCII.Code.F.underlying, UInt8(ascii: "F")),
    (ASCII.Code.G.underlying, UInt8(ascii: "G")),
    (ASCII.Code.H.underlying, UInt8(ascii: "H")),
    (ASCII.Code.I.underlying, UInt8(ascii: "I")),
    (ASCII.Code.J.underlying, UInt8(ascii: "J")),
    (ASCII.Code.K.underlying, UInt8(ascii: "K")),
    (ASCII.Code.L.underlying, UInt8(ascii: "L")),
    (ASCII.Code.M.underlying, UInt8(ascii: "M")),
    (ASCII.Code.N.underlying, UInt8(ascii: "N")),
    (ASCII.Code.O.underlying, UInt8(ascii: "O")),
    (ASCII.Code.P.underlying, UInt8(ascii: "P")),
    (ASCII.Code.Q.underlying, UInt8(ascii: "Q")),
]

private let table4: [(UInt8, UInt8)] = [
    (ASCII.Code.R.underlying, UInt8(ascii: "R")),
    (ASCII.Code.S.underlying, UInt8(ascii: "S")),
    (ASCII.Code.T.underlying, UInt8(ascii: "T")),
    (ASCII.Code.U.underlying, UInt8(ascii: "U")),
    (ASCII.Code.V.underlying, UInt8(ascii: "V")),
    (ASCII.Code.W.underlying, UInt8(ascii: "W")),
    (ASCII.Code.X.underlying, UInt8(ascii: "X")),
    (ASCII.Code.Y.underlying, UInt8(ascii: "Y")),
    (ASCII.Code.Z.underlying, UInt8(ascii: "Z")),
    (ASCII.Code.leftBracket.underlying, UInt8(ascii: "[")),
    (ASCII.Code.leftSquareBracket.underlying, UInt8(ascii: "[")),
    (ASCII.Code.reverseSlant.underlying, UInt8(ascii: "\\")),
    (ASCII.Code.reverseSolidus.underlying, UInt8(ascii: "\\")),
    (ASCII.Code.backslash.underlying, UInt8(ascii: "\\")),
    (ASCII.Code.rightBracket.underlying, UInt8(ascii: "]")),
    (ASCII.Code.rightSquareBracket.underlying, UInt8(ascii: "]")),
    (ASCII.Code.circumflexAccent.underlying, UInt8(ascii: "^")),
    (ASCII.Code.circumflex.underlying, UInt8(ascii: "^")),
    (ASCII.Code.underline.underlying, UInt8(ascii: "_")),
    (ASCII.Code.underscore.underlying, UInt8(ascii: "_")),
    (ASCII.Code.lowLine.underlying, UInt8(ascii: "_")),
    (ASCII.Code.leftSingleQuotationMark.underlying, UInt8(ascii: "`")),
    (ASCII.Code.graveAccent.underlying, UInt8(ascii: "`")),
    (ASCII.Code.backtick.underlying, UInt8(ascii: "`")),
    (ASCII.Code.a.underlying, UInt8(ascii: "a")),
    (ASCII.Code.b.underlying, UInt8(ascii: "b")),
    (ASCII.Code.c.underlying, UInt8(ascii: "c")),
    (ASCII.Code.d.underlying, UInt8(ascii: "d")),
    (ASCII.Code.e.underlying, UInt8(ascii: "e")),
    (ASCII.Code.f.underlying, UInt8(ascii: "f")),
    (ASCII.Code.g.underlying, UInt8(ascii: "g")),
    (ASCII.Code.h.underlying, UInt8(ascii: "h")),
]

private let table5: [(UInt8, UInt8)] = [
    (ASCII.Code.i.underlying, UInt8(ascii: "i")),
    (ASCII.Code.j.underlying, UInt8(ascii: "j")),
    (ASCII.Code.k.underlying, UInt8(ascii: "k")),
    (ASCII.Code.l.underlying, UInt8(ascii: "l")),
    (ASCII.Code.m.underlying, UInt8(ascii: "m")),
    (ASCII.Code.n.underlying, UInt8(ascii: "n")),
    (ASCII.Code.o.underlying, UInt8(ascii: "o")),
    (ASCII.Code.p.underlying, UInt8(ascii: "p")),
    (ASCII.Code.q.underlying, UInt8(ascii: "q")),
    (ASCII.Code.r.underlying, UInt8(ascii: "r")),
    (ASCII.Code.s.underlying, UInt8(ascii: "s")),
    (ASCII.Code.t.underlying, UInt8(ascii: "t")),
    (ASCII.Code.u.underlying, UInt8(ascii: "u")),
    (ASCII.Code.v.underlying, UInt8(ascii: "v")),
    (ASCII.Code.w.underlying, UInt8(ascii: "w")),
    (ASCII.Code.x.underlying, UInt8(ascii: "x")),
    (ASCII.Code.y.underlying, UInt8(ascii: "y")),
    (ASCII.Code.z.underlying, UInt8(ascii: "z")),
    (ASCII.Code.leftBrace.underlying, UInt8(ascii: "{")),
    (ASCII.Code.leftCurlyBracket.underlying, UInt8(ascii: "{")),
    (ASCII.Code.verticalLine.underlying, UInt8(ascii: "|")),
    (ASCII.Code.rightBrace.underlying, UInt8(ascii: "}")),
    (ASCII.Code.rightCurlyBracket.underlying, UInt8(ascii: "}")),
    (ASCII.Code.tilde.underlying, UInt8(ascii: "~")),
]

@Suite
struct `ASCII.Code Tests` {
    @Test(arguments: [table1, table2, table3, table4, table5])
    func `each named character has its value in the standard`(table: [(UInt8, UInt8)]) {
        #expect(table.map { $0.0 } == table.map { $0.1 })
    }

    @Test
    func `bit operators act on the code point`() {
        var code = ASCII.Code(0x41)
        #expect((code & ASCII.Code(0x0F)).underlying == 0x01)
        #expect((code | ASCII.Code(0x20)).underlying == 0x61)
        #expect((code ^ ASCII.Code(0x01)).underlying == 0x40)
        code |= ASCII.Code(0x20)
        #expect(code == .a)
        code &= ASCII.Code(0x5F)
        #expect(code == .A)
        code ^= ASCII.Code(0x03)
        #expect(code == .B)
    }

    @Test
    func `case changes reach only letters`() {
        #expect(ASCII.Code.A.lowercased() == .a)
        #expect(ASCII.Code.a.uppercased() == .A)
        #expect(ASCII.Code.`1`.uppercased() == .`1`)
        #expect(ASCII.Code.a(case: .upper) == .A)
    }

    @Test
    func `a carriage return and a line feed stand in that order`() {
        #expect(ASCII.Code.crlf == [.cr, .lf])
    }

    @Test
    func `codes are ASCII, ordered and hashed by code point`() {
        #expect(ASCII.Code.max.isASCII)
        #expect(ASCII.Code.A < ASCII.Code.B)
        #expect(Set<ASCII.Code>([.A, .A, .a]).count == 2)
    }

    @Test
    func `a code holds the largest ASCII value`() throws {
        let literal: ASCII.Code = 0x7F
        #expect(literal == .del)
        #expect(ASCII.Code(0x7F as UInt8) == .del)
        #expect(ASCII.Code(unchecked: Byte(bitPattern: 0x7F)) == .del)
        #expect(try ASCII.Code(Byte(bitPattern: 0x7F)) == .del)
        #expect(throws: ASCII.Code.Error.notASCII(byte: Byte(bitPattern: 0x80))) {
            try ASCII.Code(Byte(bitPattern: 0x80))
        }
    }

    @Test(.hang)
    func `the first value past ASCII stops the process`() async {
        await #expect(processExitsWith: .failure) { _ = ASCII.Code(0x80 as UInt8) }
        await #expect(processExitsWith: .failure) { _ = ASCII.Code(unchecked: Byte(bitPattern: 0x80)) }
        await #expect(processExitsWith: .failure) { _ = 0x80 as ASCII.Code }
    }

    @Test
    func `a code is a hex digit as its character is`() {
        for byte in UInt8(0)..<0x80 {
            #expect(ASCII.Code(byte).isHexDigit == Character(Unicode.Scalar(byte)).isHexDigit)
        }
    }
}
