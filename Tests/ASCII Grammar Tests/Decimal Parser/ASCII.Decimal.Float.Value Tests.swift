#if Parser
    import ASCII_Grammar
    import Byte
    import Cursor
    import Testing

    private typealias Cursor = ArraySlice<Byte>

    @Suite
    struct `ASCII.Decimal.Float.Value Tests` {}

    private func both<T: ASCII.Decimal.Float.Value>(
        _ text: String,
        as type: T.Type,
        nonfinite: ASCII.Decimal.Float.Nonfinite = .rejected
    ) throws -> [T] {
        let storage = [Byte](utf8: text)
        var input = storage[...]
        let streamed = try ASCII.Decimal.Float.Parser<Cursor, T>(nonfinite: nonfinite).parse(&input)
        #expect(input.isEmpty)
        return [streamed, try ASCII.Decimal.Float.parse(storage.span, as: type, nonfinite: nonfinite)]
    }

    private struct Generator: RandomNumberGenerator {
        var state: UInt64

        mutating func next() -> UInt64 {
            state &+= 0x9E37_79B9_7F4A_7C15
            var z = state
            z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
            z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
            return z ^ (z >> 31)
        }
    }

    private func randomText(_ generator: inout Generator, exponents: ClosedRange<Int>) -> String {
        var text = Bool.random(using: &generator) ? "-" : ""
        for _ in 0..<Int.random(in: 1...24, using: &generator) {
            text += String(Int.random(in: 0...9, using: &generator))
        }
        if Bool.random(using: &generator) {
            text += "."
            for _ in 0..<Int.random(in: 1...12, using: &generator) {
                text += String(Int.random(in: 0...9, using: &generator))
            }
        }
        return text + "e" + String(Int.random(in: exponents, using: &generator))
    }

    private func expectBits<T: ASCII.Decimal.Float.Value>(_ text: String, _ expected: T) throws {
        for value in try both(text, as: T.self) {
            #expect(value == expected && value.sign == expected.sign, "\(text): \(value) is not \(expected)")
        }
    }

    extension `ASCII.Decimal.Float.Value Tests` {

        @Test(arguments: [
            ("16777217", Float(16_777_216)),
            ("16777217.000000000000000000001", 16_777_218),
            ("16777216.999999999999999999999", 16_777_216),
            ("16777219", 16_777_220),
            ("1.000000059604644775390625", 1),
            ("1.0000000596046447753906250000001", Float(1).nextUp),
            ("1.00000005960464477539062499999999", 1),
            ("-1.0000000596046447753906250000001", -Float(1).nextUp),
            ("7.038531e-26", Float(bitPattern: 0x15AE_43FD)),
            ("3.4028234663852886e38", .greatestFiniteMagnitude),
            ("3.4028235677973362e38", .greatestFiniteMagnitude),
            ("340282356779733661637539395458142568448", .infinity),
            ("340282356779733661637539395458142568447", .greatestFiniteMagnitude),
            ("3.5e38", .infinity),
            ("-1e400", -.infinity),
            ("1.17549435e-38", .leastNormalMagnitude),
            ("1.17549421e-38", Float.leastNormalMagnitude.nextDown),
            ("1e-45", .leastNonzeroMagnitude),
            ("7.0064923216240854e-46", .leastNonzeroMagnitude),
            ("7.0064923216240852e-46", 0),
            ("-1e-400", -0.0),
        ])
        func `rounds decimal text to Float once`(_ text: String, _ expected: Float) throws {
            try expectBits(text, expected)
        }

        #if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
            @Test(arguments: [
                ("2049", Float16(2048)),
                ("2049.0000000000000000000000001", 2050),
                ("2048.9999999999999999999999999", 2048),
                ("2051", 2052),
                ("1.00048828125", 1),
                ("1.0004882812500000000000001", Float16(1).nextUp),
                ("65504", .greatestFiniteMagnitude),
                ("65519.999999999999999999999", .greatestFiniteMagnitude),
                ("65520", .infinity),
                ("-1e9", -.infinity),
                ("6.103515625e-5", .leastNormalMagnitude),
                ("6.097555160522461e-5", Float16.leastNormalMagnitude.nextDown),
                ("5.9604644775390625e-8", .leastNonzeroMagnitude),
                ("2.98023223876953125e-8", 0),
                ("2.980232238769531250000000001e-8", .leastNonzeroMagnitude),
                ("8.94069671630859375e-8", 2 * Float16.leastNonzeroMagnitude),
                ("-1e-30", -0.0),
            ])
            func `rounds decimal text to Float16 once`(_ text: String, _ expected: Float16) throws {
                try expectBits(text, expected)
            }

            @Test(arguments: [UInt64(1), 2, 3])
            func `reads random text to Float16 as the standard library does`(_ seed: UInt64) throws {
                var generator = Generator(state: seed)
                for _ in 0..<2_000 {
                    let text = randomText(&generator, exponents: -34...8)
                    try expectBits(text, try #require(Float16(text)))
                }
            }
        #endif

        @Test(arguments: [UInt64(1), 2, 3])
        func `reads random text to Float and Double as the standard library does`(_ seed: UInt64) throws {
            var generator = Generator(state: seed)
            for _ in 0..<2_000 {
                let narrow = randomText(&generator, exponents: -70...20)
                try expectBits(narrow, try #require(Float(narrow)))
                let wide = randomText(&generator, exponents: -350...320)
                try expectBits(wide, try #require(Double(wide)))
            }
        }

        @Test(arguments: [UInt64(4), 5])
        func `reads each halfway point of Float neighbours as the standard library does`(_ seed: UInt64) throws {
            var generator = Generator(state: seed)
            for _ in 0..<2_000 {
                let lower = Float(bitPattern: UInt32.random(in: 0..<0x7F7F_FFFF, using: &generator))
                let text = "\((Double(lower) + Double(lower.nextUp)) / 2)"
                try expectBits(text, try #require(Float(text)))
            }
        }

        @Test(arguments: ["inf", "-inf", "+Infinity", "INF", "nan", "-NaN"])
        func `reads the words for infinity and not a number only when asked`(_ text: String) throws {
            let expected = try #require(Float(text))
            for value in try both(text, as: Float.self, nonfinite: .accepted) {
                #expect(value.isNaN == expected.isNaN)
                #expect(value.sign == expected.sign)
                #expect(expected.isNaN || value == expected)
            }
            let storage = [Byte](utf8: text)
            var input = storage[...]
            #expect(throws: ASCII.Decimal.Float.Error.missingDigits) {
                try ASCII.Decimal.Float.Parser<Cursor, Float>().parse(&input)
            }
            #expect(input.count == storage.count)
            #expect(throws: ASCII.Decimal.Float.Error.missingDigits) {
                try ASCII.Decimal.Float.parse(storage.span)
            }
        }

        @Test
        func `leaves what follows a word and refuses an unfinished one`() throws {
            let parser = ASCII.Decimal.Float.Parser<Cursor, Double>(nonfinite: .accepted)
            var input = [Byte](utf8: "infinit")[...]
            #expect(try parser.parse(&input) == .infinity)
            #expect(input.map(\.bitPattern) == Array("init".utf8))
            var unfinished = [Byte](utf8: "-na")[...]
            #expect(throws: ASCII.Decimal.Float.Error.missingDigits) {
                try parser.parse(&unfinished)
            }
            #expect(unfinished.count == 3)
            let trailing = [Byte](utf8: "infx")
            #expect(throws: ASCII.Decimal.Float.Error.malformed) {
                try ASCII.Decimal.Float.parse(trailing.span, nonfinite: .accepted)
            }
        }
    }
#endif
