#if Parser
    import ASCII_Grammar
    import Byte
    import Cursor
    import Testing

    private typealias Cursor = ArraySlice<Byte>

    @Suite
    struct `ASCII.Decimal.Float.Parser Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }

    private func bytes(_ s: String) -> Cursor {
        [Byte](utf8: s)[...]
    }

    private func parse(_ s: String) throws(ASCII.Decimal.Float.Error) -> Double {
        let parser = ASCII.Decimal.Float.Parser<Cursor, Double>()
        var input = bytes(s)
        return try parser.parse(&input)
    }

    extension `ASCII.Decimal.Float.Parser Tests`.Unit {

        @Test
        func `integer literal`() throws {
            #expect(try parse("42") == 42.0)
            #expect(try parse("0") == 0.0)
            #expect(try parse("1") == 1.0)
        }

        @Test
        func `negative integer`() throws {
            #expect(try parse("-1") == -1.0)
            #expect(try parse("-42") == -42.0)
        }

        @Test
        func `explicit positive sign`() throws {
            #expect(try parse("+1") == 1.0)
            #expect(try parse("+42") == 42.0)
        }

        @Test
        func `simple fraction`() throws {
            #expect(try parse("3.14") == 3.14)
            #expect(try parse("0.5") == 0.5)
            #expect(try parse("0.25") == 0.25)
        }

        @Test
        func `negative fraction`() throws {
            #expect(try parse("-3.14") == -3.14)
            #expect(try parse("-0.001") == -0.001)
        }

        @Test
        func `exponent positive`() throws {
            #expect(try parse("1e2") == 100.0)
            #expect(try parse("1.5e3") == 1500.0)
            #expect(try parse("3.14e2") == 314.0)
        }

        @Test
        func `exponent negative`() throws {
            #expect(try parse("1e-2") == 0.01)
            #expect(try parse("1.5e-3") == 0.0015)
        }

        @Test
        func `exponent capital E`() throws {
            #expect(try parse("1E2") == 100.0)
            #expect(try parse("1.5E-3") == 0.0015)
        }

        @Test
        func `exponent explicit positive sign`() throws {
            #expect(try parse("1e+2") == 100.0)
            #expect(try parse("1.5e+3") == 1500.0)
        }

        @Test
        func `negative zero`() throws {
            let v = try parse("-0")
            #expect(v == 0.0)
            #expect(v.sign == .minus)
        }

        @Test
        func `negative zero with fraction`() throws {
            let v = try parse("-0.0")
            #expect(v == 0.0)
            #expect(v.sign == .minus)
        }

        @Test
        func `leading zeros`() throws {
            #expect(try parse("007") == 7.0)
            #expect(try parse("01.5") == 1.5)
        }

        @Test
        func `trailing fractional zeros`() throws {
            #expect(try parse("1.500") == 1.5)
            #expect(try parse("3.140000") == 3.14)
        }
    }

    extension `ASCII.Decimal.Float.Parser Tests`.`Edge Case` {

        @Test
        func `empty input`() throws {
            let parser = ASCII.Decimal.Float.Parser<Cursor, Double>()
            var input = bytes("")
            #expect(throws: ASCII.Decimal.Float.Error.empty) {
                try parser.parse(&input)
            }
        }

        @Test
        func `sign only`() throws {
            let parser = ASCII.Decimal.Float.Parser<Cursor, Double>()
            var input = bytes("-")
            #expect(throws: ASCII.Decimal.Float.Error.missingDigits) {
                try parser.parse(&input)
            }
        }

        @Test
        func `stops at non-numeric byte`() throws {
            let parser = ASCII.Decimal.Float.Parser<Cursor, Double>()
            var input = bytes("3.14abc")
            let v = try parser.parse(&input)
            #expect(v == 3.14)
            #expect(input.first == Byte(bitPattern: 0x61))
        }

        @Test
        func `rewinds trailing e with no digits`() throws {

            let parser = ASCII.Decimal.Float.Parser<Cursor, Double>()
            var input = bytes("1e")
            let v = try parser.parse(&input)
            #expect(v == 1.0)
            #expect(input.first == Byte(bitPattern: 0x65))
        }

        @Test
        func `large positive exponent overflows to infinity`() throws {
            let v = try parse("1e400")
            #expect(v == .infinity)
        }

        @Test
        func `large negative exponent underflows to zero`() throws {
            let v = try parse("1e-400")
            #expect(v == 0.0)
        }

        @Test
        func `subnormal value`() throws {

            let v = try parse("1e-310")
            #expect(v > 0)
            #expect(v < Double.leastNormalMagnitude)
        }

        @Test
        func `smallest subnormal`() throws {

            let v = try parse("5e-324")
            #expect(v == Double.leastNonzeroMagnitude)
        }

        @Test
        func `pi to many digits`() throws {
            let pi = 3.141592653589793
            #expect(try parse("3.141592653589793") == pi)
            #expect(try parse("3.14159265358979323846") == pi)
        }

        @Test
        func `canada coordinate shape`() throws {

            let v = try parse("-65.613616999999977")
            #expect(v == -65.613616999999977)
        }

        @Test
        func `19-digit mantissa boundary`() throws {

            #expect(try parse("1234567890123456789") == 1234567890123456789.0)
        }

        @Test
        func `20-digit mantissa slow path`() throws {

            let v = try parse("12345678901234567890")
            #expect(v == 12345678901234567890.0)
        }
    }

    extension `ASCII.Decimal.Float.Parser Tests`.Integration {

        @Test
        func `parses then stops on whitespace`() throws {
            let parser = ASCII.Decimal.Float.Parser<Cursor, Double>()
            var input = bytes("42.5 next")
            let v = try parser.parse(&input)
            #expect(v == 42.5)
            #expect(input.first == Byte(bitPattern: 0x20))
        }

        @Test
        func `parses then stops on comma`() throws {
            let parser = ASCII.Decimal.Float.Parser<Cursor, Double>()
            var input = bytes("1.5,2.5")
            let v = try parser.parse(&input)
            #expect(v == 1.5)
            #expect(input.first == Byte(bitPattern: 0x2C))
        }

        @Test
        func `agrees with stdlib on JSON-typical numbers`() throws {
            let cases: [String] = [
                "0", "0.0", "1", "1.0", "-1", "1e10", "1e-10",
                "3.14", "2.718281828", "-273.15",
                "6.022e23", "1.602176634e-19",
                "1.7976931348623157e308",
                "2.2250738585072014e-308",
                "0.1", "0.2", "0.3",
            ]
            for s in cases {
                let mine = try parse(s)
                let stdlib = Double(s)!
                #expect(mine == stdlib, "mismatch on \(s): mine=\(mine) stdlib=\(stdlib)")
            }
        }

        @Test
        func `agrees with stdlib on tricky exponents`() throws {

            let cases: [String] = [
                "1e23", "1e24", "1e50", "1e100", "1e-50",
                "1.234567890123456789e25",
                "9.999999999999999e307",
                "1.5e-200", "1.5e200",
            ]
            for s in cases {
                let mine = try parse(s)
                let stdlib = Double(s)!
                #expect(mine == stdlib, "mismatch on \(s): mine=\(mine) stdlib=\(stdlib)")
            }
        }

        @Test
        func `agrees with stdlib on round-to-even edges`() throws {

            let cases: [String] = [
                "1.0", "2.0", "0.5",
                "1.7976931348623157e308",
                "5e-324",

                "7.3177701707893310e+15",
                "2.2250738585072011e-308",
            ]
            for s in cases {
                let mine = try parse(s)
                let stdlib = Double(s)!
                #expect(
                    mine == stdlib,
                    "mismatch on \(s): mine=\(mine.bitPattern.hex) stdlib=\(stdlib.bitPattern.hex)"
                )
            }
        }
    }

    extension UInt64 {
        fileprivate var hex: String { String(self, radix: 16) }
    }

    extension `ASCII.Decimal.Float.Parser Tests`.Integration {
        @Test(arguments: [
            "1e400", "10000000000000000000e381",
            "-1e400", "-10000000000000000000e381",
            "1e-400", "10000000000000000000e-419",
            "-1e-400", "-10000000000000000000e-419",
        ])
        func `exponent extremes agree across mantissa paths`(_ text: String) throws {
            let expected = try #require(Double(text))
            var input = bytes(text + ",tail")
            let value = try ASCII.Decimal.Float.Parser<Cursor, Double>().parse(&input)
            #expect(value.bitPattern == expected.bitPattern)
            #expect(input.map(\.bitPattern) == Array(",tail".utf8))
            let storage = [Byte](utf8: text)
            let contiguous = try ASCII.Decimal.Float.parse(storage.span)
            #expect(contiguous.bitPattern == expected.bitPattern)
        }
    }

    extension `ASCII.Decimal.Float.Parser Tests`.`Edge Case` {
        @Test(arguments: ["1.5,tail", "42 ", "1e5x", "1e", "1.0e+", "-3.25abc", "12345678901234567890123x"])
        func `contiguous parse rejects bytes left after the number`(_ text: String) {
            let storage = [Byte](utf8: text)
            #expect(throws: ASCII.Decimal.Float.Error.malformed) {
                try ASCII.Decimal.Float.parse(storage.span)
            }
        }

        @Test(arguments: ["1.5", "42", "1e5", "-3.25", "12345678901234567890123"])
        func `contiguous parse accepts a span holding only the number`(_ text: String) throws {
            let storage = [Byte](utf8: text)
            let value = try ASCII.Decimal.Float.parse(storage.span)
            #expect(value == Double(text))
        }
    }

    private func parseSpan(_ s: String, _ nonfinite: ASCII.Decimal.Float.Nonfinite) throws(ASCII.Decimal.Float.Error) -> Double {
        let bytes = [Byte](utf8: s)
        return try ASCII.Decimal.Float.parse(bytes.span, nonfinite: nonfinite)
    }

    extension `ASCII.Decimal.Float.Parser Tests`.`Edge Case` {

        @Test(arguments: [
            "9007199254740991", "9007199254740992", "9007199254740993", "9007199254740993e-22", "5e22", "5e-22",
            "5e23", "5e-23", "1e308", "17976931348623157e292", "1.7976931348623158e308", "1.8e308", "1e309",
            "2.2250738585072011e-308", "2.2250738585072012e-308", "2.2250738585072014e-308", "4.9e-324", "2.4e-324", "2.5e-324", "1e-342",
            "1e-343", "9999999999999999999e-342", "9999999999999999999e308", "1e-999999999", "1e999999999", "0e999",
            "12345678901234567890", "1234567890.12345678901", "0.00000000000000000000001", "-.5", "-5.", "+5.e3",
            "4.503599627370497e15", "8.5e-5", "1e-5", "3e-310", "-1e-400",
        ])
        func `both ways to parse agree with the standard library to the last bit`(text: String) throws {
            let expected = try #require(Double(text))
            #expect(try parse(text).bitPattern == expected.bitPattern)
            #expect(try parseSpan(text, .rejected).bitPattern == expected.bitPattern)
        }

        @Test
        func `many mantissas and powers agree with the standard library to the last bit`() throws {
            var state: UInt64 = 0x9E37_79B9_7F4A_7C15
            for power in -345...312 {
                state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
                let text = "\(state >> (state & 0x3F))e\(power)"
                let expected = try #require(Double(text))
                #expect(try parse(text).bitPattern == expected.bitPattern)
                #expect(try parseSpan(text, .rejected).bitPattern == expected.bitPattern)
            }
        }

        @Test(arguments: [
            ("inf", Double.infinity), ("+INF", .infinity), ("-inf", -.infinity), ("Infinity", .infinity),
            ("-INFINITY", -.infinity),
        ])
        func `a span holds an accepted word whole`(text: String, expected: Double) throws {
            #expect(try parseSpan(text, .accepted) == expected)
        }

        @Test
        func `a span refuses what is no number`() throws {
            #expect(try parseSpan("NaN", .accepted).isNaN)
            #expect(throws: ASCII.Decimal.Float.Error.empty) { try parseSpan("", .accepted) }
            for text in ["infx", "infinit", "infinityx", "nanx", "1x", "1e", "1e+"] {
                #expect(throws: ASCII.Decimal.Float.Error.malformed) { try parseSpan(text, .accepted) }
            }
            for text in ["in", "i", "na", "-", "+", ".", "inf", "nan"] {
                #expect(throws: ASCII.Decimal.Float.Error.missingDigits) {
                    try parseSpan(text, text.count == 3 ? .rejected : .accepted)
                }
            }
        }

        @Test(arguments: ["1e", "1e+", "1ex", "1e-x"])
        func `an exponent without digits is left in the input`(text: String) throws {
            var input = bytes(text)
            #expect(try ASCII.Decimal.Float.Parser<Cursor, Double>().parse(&input) == 1)
            #expect(input == bytes(text).dropFirst())
        }

        @Test
        func `a number that needs its text again ends where it ended`() throws {
            var input = bytes("12345678901234567890123,rest")
            #expect(try ASCII.Decimal.Float.Parser<Cursor, Double>().parse(&input) == 1.2345678901234567890123e22)
            #expect(input == bytes(",rest"))
        }
    }

    extension `ASCII.Decimal.Float.Parser Tests`.`Edge Case` {

        @Test(arguments: [
            ("94999388888888888888888888888888388056994880.84880349992399", 0x4911_0A28_731F_D6F4 as UInt64),
            ("90999388888188888800000000000000000000000000.00000000000000", 0x4910_527C_ACF8_47E4),
            ("-94999388888888888888888888888888388056994880.84880349992399", 0xC911_0A28_731F_D6F4),
        ])
        func `a long number the standard library stops on is read`(text: String, bits: UInt64) throws {
            let storage = [Byte](utf8: text)
            #expect(try ASCII.Decimal.Float.parse(storage.span).bitPattern == bits)
            #expect(try parse(text).bitPattern == bits)
        }
    }
#endif
