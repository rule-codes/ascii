public import Carrier

extension Carrier.`Protocol` where Underlying == UInt8 {

    @inlinable
    public static var ascii: ASCII.Namespace<Self>.Type {
        ASCII.Namespace<Self>.self
    }
}

extension ASCII {

    public enum Namespace<Owner: Carrier.`Protocol`> where Owner.Underlying == UInt8 {}
}

extension ASCII.Namespace {

    @inlinable
    internal static func owner(_ code: ASCII.Code) -> Owner {
        Owner(code.underlying & 0x7F)
    }
}

extension ASCII.Namespace {

    public static var nul: Owner { owner(.nul) }

    public static var soh: Owner { owner(.soh) }

    public static var stx: Owner { owner(.stx) }

    public static var etx: Owner { owner(.etx) }

    public static var eot: Owner { owner(.eot) }

    public static var enq: Owner { owner(.enq) }

    public static var ack: Owner { owner(.ack) }

    public static var bel: Owner { owner(.bel) }

    public static var bs: Owner { owner(.bs) }

    public static var htab: Owner { owner(.htab) }

    public static var tab: Owner { owner(.tab) }

    public static var lf: Owner { owner(.lf) }

    public static var newline: Owner { owner(.newline) }

    public static var vtab: Owner { owner(.vtab) }

    public static var ff: Owner { owner(.ff) }

    public static var cr: Owner { owner(.cr) }

    public static var so: Owner { owner(.so) }

    public static var si: Owner { owner(.si) }

    public static var dle: Owner { owner(.dle) }

    public static var dc1: Owner { owner(.dc1) }

    public static var dc2: Owner { owner(.dc2) }

    public static var dc3: Owner { owner(.dc3) }

    public static var dc4: Owner { owner(.dc4) }

    public static var nak: Owner { owner(.nak) }

    public static var syn: Owner { owner(.syn) }

    public static var etb: Owner { owner(.etb) }

    public static var can: Owner { owner(.can) }

    public static var em: Owner { owner(.em) }

    public static var sub: Owner { owner(.sub) }

    public static var esc: Owner { owner(.esc) }

    public static var fs: Owner { owner(.fs) }

    public static var gs: Owner { owner(.gs) }

    public static var rs: Owner { owner(.rs) }

    public static var us: Owner { owner(.us) }

    public static var del: Owner { owner(.del) }
}

extension ASCII.Namespace {

    public static var sp: Owner { owner(.sp) }

    public static var space: Owner { owner(.space) }
}

extension ASCII.Namespace {

    public static var exclamationPoint: Owner { owner(.exclamationPoint) }

    public static var exclamationMark: Owner { owner(.exclamationMark) }

    public static var quotationMark: Owner { owner(.quotationMark) }

    public static var dquote: Owner { owner(.dquote) }

    public static var numberSign: Owner { owner(.numberSign) }

    public static var dollarSign: Owner { owner(.dollarSign) }

    public static var percentSign: Owner { owner(.percentSign) }

    public static var ampersand: Owner { owner(.ampersand) }

    public static var apostrophe: Owner { owner(.apostrophe) }

    public static var leftParenthesis: Owner { owner(.leftParenthesis) }

    public static var rightParenthesis: Owner { owner(.rightParenthesis) }

    public static var asterisk: Owner { owner(.asterisk) }

    public static var plusSign: Owner { owner(.plusSign) }

    public static var plus: Owner { owner(.plus) }

    public static var comma: Owner { owner(.comma) }

    public static var hyphen: Owner { owner(.hyphen) }

    public static var period: Owner { owner(.period) }

    public static var slant: Owner { owner(.slant) }

    public static var solidus: Owner { owner(.solidus) }

    public static var slash: Owner { owner(.slash) }

}

extension ASCII.Namespace {

    public static var `0`: Owner { owner(.`0`) }

    public static var `1`: Owner { owner(.`1`) }

    public static var `2`: Owner { owner(.`2`) }

    public static var `3`: Owner { owner(.`3`) }

    public static var `4`: Owner { owner(.`4`) }

    public static var `5`: Owner { owner(.`5`) }

    public static var `6`: Owner { owner(.`6`) }

    public static var `7`: Owner { owner(.`7`) }

    public static var `8`: Owner { owner(.`8`) }

    public static var `9`: Owner { owner(.`9`) }
}

extension ASCII.Namespace {

    public static var colon: Owner { owner(.colon) }

    public static var semicolon: Owner { owner(.semicolon) }

    public static var lessThanSign: Owner { owner(.lessThanSign) }

    public static var lt: Owner { owner(.lt) }

    public static var equalsSign: Owner { owner(.equalsSign) }

    public static var greaterThanSign: Owner { owner(.greaterThanSign) }

    public static var gt: Owner { owner(.gt) }

    public static var questionMark: Owner { owner(.questionMark) }

    public static var commercialAt: Owner { owner(.commercialAt) }

    public static var at: Owner { owner(.at) }

}

extension ASCII.Namespace {

    public static var A: Owner { owner(.A) }

    public static var B: Owner { owner(.B) }

    public static var C: Owner { owner(.C) }

    public static var D: Owner { owner(.D) }

    public static var E: Owner { owner(.E) }

    public static var F: Owner { owner(.F) }

    public static var G: Owner { owner(.G) }

    public static var H: Owner { owner(.H) }

    public static var I: Owner { owner(.I) }

    public static var J: Owner { owner(.J) }

    public static var K: Owner { owner(.K) }

    public static var L: Owner { owner(.L) }

    public static var M: Owner { owner(.M) }

    public static var N: Owner { owner(.N) }

    public static var O: Owner { owner(.O) }

    public static var P: Owner { owner(.P) }

    public static var Q: Owner { owner(.Q) }

    public static var R: Owner { owner(.R) }

    public static var S: Owner { owner(.S) }

    public static var T: Owner { owner(.T) }

    public static var U: Owner { owner(.U) }

    public static var V: Owner { owner(.V) }

    public static var W: Owner { owner(.W) }

    public static var X: Owner { owner(.X) }

    public static var Y: Owner { owner(.Y) }

    public static var Z: Owner { owner(.Z) }
}

extension ASCII.Namespace {

    public static var leftBracket: Owner { owner(.leftBracket) }

    public static var leftSquareBracket: Owner { owner(.leftSquareBracket) }

    public static var reverseSlant: Owner { owner(.reverseSlant) }

    public static var reverseSolidus: Owner { owner(.reverseSolidus) }

    public static var backslash: Owner { owner(.backslash) }

    public static var rightBracket: Owner { owner(.rightBracket) }

    public static var rightSquareBracket: Owner { owner(.rightSquareBracket) }

    public static var circumflexAccent: Owner { owner(.circumflexAccent) }

    public static var circumflex: Owner { owner(.circumflex) }

    public static var underline: Owner { owner(.underline) }

    public static var underscore: Owner { owner(.underscore) }

    public static var lowLine: Owner { owner(.lowLine) }

    public static var leftSingleQuotationMark: Owner {
        owner(.leftSingleQuotationMark)
    }

    public static var graveAccent: Owner { owner(.graveAccent) }

    public static var backtick: Owner { owner(.backtick) }
}

extension ASCII.Namespace {

    public static var a: Owner { owner(.a) }

    public static var b: Owner { owner(.b) }

    public static var c: Owner { owner(.c) }

    public static var d: Owner { owner(.d) }

    public static var e: Owner { owner(.e) }

    public static var f: Owner { owner(.f) }

    public static var g: Owner { owner(.g) }

    public static var h: Owner { owner(.h) }

    public static var i: Owner { owner(.i) }

    public static var j: Owner { owner(.j) }

    public static var k: Owner { owner(.k) }

    public static var l: Owner { owner(.l) }

    public static var m: Owner { owner(.m) }

    public static var n: Owner { owner(.n) }

    public static var o: Owner { owner(.o) }

    public static var p: Owner { owner(.p) }

    public static var q: Owner { owner(.q) }

    public static var r: Owner { owner(.r) }

    public static var s: Owner { owner(.s) }

    public static var t: Owner { owner(.t) }

    public static var u: Owner { owner(.u) }

    public static var v: Owner { owner(.v) }

    public static var w: Owner { owner(.w) }

    public static var x: Owner { owner(.x) }

    public static var y: Owner { owner(.y) }

    public static var z: Owner { owner(.z) }
}

extension ASCII.Namespace {

    public static var leftBrace: Owner { owner(.leftBrace) }

    public static var leftCurlyBracket: Owner { owner(.leftCurlyBracket) }

    public static var verticalLine: Owner { owner(.verticalLine) }

    public static var rightBrace: Owner { owner(.rightBrace) }

    public static var rightCurlyBracket: Owner { owner(.rightCurlyBracket) }

    public static var tilde: Owner { owner(.tilde) }
}
