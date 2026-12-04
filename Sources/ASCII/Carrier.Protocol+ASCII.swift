public import Carrier

extension Carrier.`Protocol` where Underlying == UInt8 {

    @inlinable
    public static var ascii: ASCII.Namespace<Self>.Type {
        ASCII.Namespace<Self>.self
    }
}

extension ASCII {

    @frozen
    public enum Namespace<Owner: Carrier.`Protocol`> where Owner.Underlying == UInt8 {}
}

extension ASCII.Namespace {

    public static var nul: Owner { Owner(ASCII.Code.nul.underlying) }

    public static var soh: Owner { Owner(ASCII.Code.soh.underlying) }

    public static var stx: Owner { Owner(ASCII.Code.stx.underlying) }

    public static var etx: Owner { Owner(ASCII.Code.etx.underlying) }

    public static var eot: Owner { Owner(ASCII.Code.eot.underlying) }

    public static var enq: Owner { Owner(ASCII.Code.enq.underlying) }

    public static var ack: Owner { Owner(ASCII.Code.ack.underlying) }

    public static var bel: Owner { Owner(ASCII.Code.bel.underlying) }

    public static var bs: Owner { Owner(ASCII.Code.bs.underlying) }

    public static var htab: Owner { Owner(ASCII.Code.htab.underlying) }

    public static var tab: Owner { Owner(ASCII.Code.tab.underlying) }

    public static var lf: Owner { Owner(ASCII.Code.lf.underlying) }

    public static var newline: Owner { Owner(ASCII.Code.newline.underlying) }

    public static var vtab: Owner { Owner(ASCII.Code.vtab.underlying) }

    public static var ff: Owner { Owner(ASCII.Code.ff.underlying) }

    public static var cr: Owner { Owner(ASCII.Code.cr.underlying) }

    public static var so: Owner { Owner(ASCII.Code.so.underlying) }

    public static var si: Owner { Owner(ASCII.Code.si.underlying) }

    public static var dle: Owner { Owner(ASCII.Code.dle.underlying) }

    public static var dc1: Owner { Owner(ASCII.Code.dc1.underlying) }

    public static var dc2: Owner { Owner(ASCII.Code.dc2.underlying) }

    public static var dc3: Owner { Owner(ASCII.Code.dc3.underlying) }

    public static var dc4: Owner { Owner(ASCII.Code.dc4.underlying) }

    public static var nak: Owner { Owner(ASCII.Code.nak.underlying) }

    public static var syn: Owner { Owner(ASCII.Code.syn.underlying) }

    public static var etb: Owner { Owner(ASCII.Code.etb.underlying) }

    public static var can: Owner { Owner(ASCII.Code.can.underlying) }

    public static var em: Owner { Owner(ASCII.Code.em.underlying) }

    public static var sub: Owner { Owner(ASCII.Code.sub.underlying) }

    public static var esc: Owner { Owner(ASCII.Code.esc.underlying) }

    public static var fs: Owner { Owner(ASCII.Code.fs.underlying) }

    public static var gs: Owner { Owner(ASCII.Code.gs.underlying) }

    public static var rs: Owner { Owner(ASCII.Code.rs.underlying) }

    public static var us: Owner { Owner(ASCII.Code.us.underlying) }

    public static var del: Owner { Owner(ASCII.Code.del.underlying) }
}

extension ASCII.Namespace {

    public static var sp: Owner { Owner(ASCII.Code.sp.underlying) }

    public static var space: Owner { Owner(ASCII.Code.space.underlying) }
}

extension ASCII.Namespace {

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x21 in INCITS 4-1986.
    public static var exclamationPoint: Owner { Owner(ASCII.Code.exclamationPoint.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0021 in ISO/IEC 10646, EXCLAMATION MARK.
    public static var exclamationMark: Owner { Owner(ASCII.Code.exclamationMark.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0022 in ISO/IEC 10646, QUOTATION MARK.
    public static var quotationMark: Owner { Owner(ASCII.Code.quotationMark.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "quotationMark")
    public static var doubleQuote: Owner { quotationMark }

    public static var dquote: Owner { Owner(ASCII.Code.dquote.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0023 in ISO/IEC 10646, NUMBER SIGN.
    public static var numberSign: Owner { Owner(ASCII.Code.numberSign.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0024 in ISO/IEC 10646, DOLLAR SIGN.
    public static var dollarSign: Owner { Owner(ASCII.Code.dollarSign.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0025 in ISO/IEC 10646, PERCENT SIGN.
    public static var percentSign: Owner { Owner(ASCII.Code.percentSign.underlying) }

    public static var ampersand: Owner { Owner(ASCII.Code.ampersand.underlying) }

    public static var apostrophe: Owner { Owner(ASCII.Code.apostrophe.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0028 in ISO/IEC 10646, LEFT PARENTHESIS.
    public static var leftParenthesis: Owner { Owner(ASCII.Code.leftParenthesis.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0029 in ISO/IEC 10646, RIGHT PARENTHESIS.
    public static var rightParenthesis: Owner { Owner(ASCII.Code.rightParenthesis.underlying) }

    public static var asterisk: Owner { Owner(ASCII.Code.asterisk.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+002B in ISO/IEC 10646, PLUS SIGN.
    public static var plusSign: Owner { Owner(ASCII.Code.plusSign.underlying) }

    public static var plus: Owner { Owner(ASCII.Code.plus.underlying) }

    public static var comma: Owner { Owner(ASCII.Code.comma.underlying) }

    public static var hyphen: Owner { Owner(ASCII.Code.hyphen.underlying) }

    public static var period: Owner { Owner(ASCII.Code.period.underlying) }

    public static var slant: Owner { Owner(ASCII.Code.slant.underlying) }

    public static var solidus: Owner { Owner(ASCII.Code.solidus.underlying) }

    public static var slash: Owner { Owner(ASCII.Code.slash.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "slash")
    public static var forwardSlash: Owner { slash }

}

extension ASCII.Namespace {

    public static var `0`: Owner { Owner(ASCII.Code.`0`.underlying) }

    public static var `1`: Owner { Owner(ASCII.Code.`1`.underlying) }

    public static var `2`: Owner { Owner(ASCII.Code.`2`.underlying) }

    public static var `3`: Owner { Owner(ASCII.Code.`3`.underlying) }

    public static var `4`: Owner { Owner(ASCII.Code.`4`.underlying) }

    public static var `5`: Owner { Owner(ASCII.Code.`5`.underlying) }

    public static var `6`: Owner { Owner(ASCII.Code.`6`.underlying) }

    public static var `7`: Owner { Owner(ASCII.Code.`7`.underlying) }

    public static var `8`: Owner { Owner(ASCII.Code.`8`.underlying) }

    public static var `9`: Owner { Owner(ASCII.Code.`9`.underlying) }
}

extension ASCII.Namespace {

    public static var colon: Owner { Owner(ASCII.Code.colon.underlying) }

    public static var semicolon: Owner { Owner(ASCII.Code.semicolon.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+003C in ISO/IEC 10646, LESS-THAN SIGN.
    public static var lessThanSign: Owner { Owner(ASCII.Code.lessThanSign.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "lessThanSign")
    public static var lessThan: Owner { lessThanSign }

    public static var lt: Owner { Owner(ASCII.Code.lt.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+003D in ISO/IEC 10646, EQUALS SIGN.
    public static var equalsSign: Owner { Owner(ASCII.Code.equalsSign.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+003E in ISO/IEC 10646, GREATER-THAN SIGN.
    public static var greaterThanSign: Owner { Owner(ASCII.Code.greaterThanSign.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "greaterThanSign")
    public static var greaterThan: Owner { greaterThanSign }

    public static var gt: Owner { Owner(ASCII.Code.gt.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+003F in ISO/IEC 10646, QUESTION MARK.
    public static var questionMark: Owner { Owner(ASCII.Code.questionMark.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0040 in ISO/IEC 10646, COMMERCIAL AT.
    public static var commercialAt: Owner { Owner(ASCII.Code.commercialAt.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: a forwarder that keeps the old name for one landing (rule-codes/Issues#100).
    @available(*, deprecated, renamed: "commercialAt")
    public static var atSign: Owner { commercialAt }

    public static var at: Owner { Owner(ASCII.Code.at.underlying) }

}

extension ASCII.Namespace {

    public static var A: Owner { Owner(ASCII.Code.A.underlying) }

    public static var B: Owner { Owner(ASCII.Code.B.underlying) }

    public static var C: Owner { Owner(ASCII.Code.C.underlying) }

    public static var D: Owner { Owner(ASCII.Code.D.underlying) }

    public static var E: Owner { Owner(ASCII.Code.E.underlying) }

    public static var F: Owner { Owner(ASCII.Code.F.underlying) }

    public static var G: Owner { Owner(ASCII.Code.G.underlying) }

    public static var H: Owner { Owner(ASCII.Code.H.underlying) }

    public static var I: Owner { Owner(ASCII.Code.I.underlying) }

    public static var J: Owner { Owner(ASCII.Code.J.underlying) }

    public static var K: Owner { Owner(ASCII.Code.K.underlying) }

    public static var L: Owner { Owner(ASCII.Code.L.underlying) }

    public static var M: Owner { Owner(ASCII.Code.M.underlying) }

    public static var N: Owner { Owner(ASCII.Code.N.underlying) }

    public static var O: Owner { Owner(ASCII.Code.O.underlying) }

    public static var P: Owner { Owner(ASCII.Code.P.underlying) }

    public static var Q: Owner { Owner(ASCII.Code.Q.underlying) }

    public static var R: Owner { Owner(ASCII.Code.R.underlying) }

    public static var S: Owner { Owner(ASCII.Code.S.underlying) }

    public static var T: Owner { Owner(ASCII.Code.T.underlying) }

    public static var U: Owner { Owner(ASCII.Code.U.underlying) }

    public static var V: Owner { Owner(ASCII.Code.V.underlying) }

    public static var W: Owner { Owner(ASCII.Code.W.underlying) }

    public static var X: Owner { Owner(ASCII.Code.X.underlying) }

    public static var Y: Owner { Owner(ASCII.Code.Y.underlying) }

    public static var Z: Owner { Owner(ASCII.Code.Z.underlying) }
}

extension ASCII.Namespace {

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x5B in INCITS 4-1986.
    public static var leftBracket: Owner { Owner(ASCII.Code.leftBracket.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005B in ISO/IEC 10646, LEFT SQUARE BRACKET.
    public static var leftSquareBracket: Owner { Owner(ASCII.Code.leftSquareBracket.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x5C in INCITS 4-1986.
    public static var reverseSlant: Owner { Owner(ASCII.Code.reverseSlant.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005C in ISO/IEC 10646, REVERSE SOLIDUS.
    public static var reverseSolidus: Owner { Owner(ASCII.Code.reverseSolidus.underlying) }

    public static var backslash: Owner { Owner(ASCII.Code.backslash.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x5D in INCITS 4-1986.
    public static var rightBracket: Owner { Owner(ASCII.Code.rightBracket.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005D in ISO/IEC 10646, RIGHT SQUARE BRACKET.
    public static var rightSquareBracket: Owner { Owner(ASCII.Code.rightSquareBracket.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005E in ISO/IEC 10646, CIRCUMFLEX ACCENT.
    public static var circumflexAccent: Owner { Owner(ASCII.Code.circumflexAccent.underlying) }

    public static var circumflex: Owner { Owner(ASCII.Code.circumflex.underlying) }

    public static var underline: Owner { Owner(ASCII.Code.underline.underlying) }

    public static var underscore: Owner { Owner(ASCII.Code.underscore.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+005F in ISO/IEC 10646, LOW LINE.
    public static var lowLine: Owner { Owner(ASCII.Code.lowLine.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x60 in INCITS 4-1986.
    public static var leftSingleQuotationMark: Owner {
        Owner(ASCII.Code.leftSingleQuotationMark.underlying)
    }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+0060 in ISO/IEC 10646, GRAVE ACCENT.
    public static var graveAccent: Owner { Owner(ASCII.Code.graveAccent.underlying) }

    public static var backtick: Owner { Owner(ASCII.Code.backtick.underlying) }
}

extension ASCII.Namespace {

    public static var a: Owner { Owner(ASCII.Code.a.underlying) }

    public static var b: Owner { Owner(ASCII.Code.b.underlying) }

    public static var c: Owner { Owner(ASCII.Code.c.underlying) }

    public static var d: Owner { Owner(ASCII.Code.d.underlying) }

    public static var e: Owner { Owner(ASCII.Code.e.underlying) }

    public static var f: Owner { Owner(ASCII.Code.f.underlying) }

    public static var g: Owner { Owner(ASCII.Code.g.underlying) }

    public static var h: Owner { Owner(ASCII.Code.h.underlying) }

    public static var i: Owner { Owner(ASCII.Code.i.underlying) }

    public static var j: Owner { Owner(ASCII.Code.j.underlying) }

    public static var k: Owner { Owner(ASCII.Code.k.underlying) }

    public static var l: Owner { Owner(ASCII.Code.l.underlying) }

    public static var m: Owner { Owner(ASCII.Code.m.underlying) }

    public static var n: Owner { Owner(ASCII.Code.n.underlying) }

    public static var o: Owner { Owner(ASCII.Code.o.underlying) }

    public static var p: Owner { Owner(ASCII.Code.p.underlying) }

    public static var q: Owner { Owner(ASCII.Code.q.underlying) }

    public static var r: Owner { Owner(ASCII.Code.r.underlying) }

    public static var s: Owner { Owner(ASCII.Code.s.underlying) }

    public static var t: Owner { Owner(ASCII.Code.t.underlying) }

    public static var u: Owner { Owner(ASCII.Code.u.underlying) }

    public static var v: Owner { Owner(ASCII.Code.v.underlying) }

    public static var w: Owner { Owner(ASCII.Code.w.underlying) }

    public static var x: Owner { Owner(ASCII.Code.x.underlying) }

    public static var y: Owner { Owner(ASCII.Code.y.underlying) }

    public static var z: Owner { Owner(ASCII.Code.z.underlying) }
}

extension ASCII.Namespace {

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x7B in INCITS 4-1986.
    public static var leftBrace: Owner { Owner(ASCII.Code.leftBrace.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+007B in ISO/IEC 10646, LEFT CURLY BRACKET.
    public static var leftCurlyBracket: Owner { Owner(ASCII.Code.leftCurlyBracket.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+007C in ISO/IEC 10646, VERTICAL LINE.
    public static var verticalLine: Owner { Owner(ASCII.Code.verticalLine.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of 0x7D in INCITS 4-1986.
    public static var rightBrace: Owner { Owner(ASCII.Code.rightBrace.underlying) }

    // swift-linter:disable:next compound identifier
    // REASON: the character name of U+007D in ISO/IEC 10646, RIGHT CURLY BRACKET.
    public static var rightCurlyBracket: Owner { Owner(ASCII.Code.rightCurlyBracket.underlying) }

    public static var tilde: Owner { Owner(ASCII.Code.tilde.underlying) }
}
