#if Parser
    import ASCII_Grammar
    import Byte
    import Cursor
    import Radix
    import Testing

    private typealias Cursor = ArraySlice<Byte>

    @Suite
    struct `ASCII.Integer.Parser Tests` {}

    private func parse<T: FixedWidthInteger>(
        _ text: String,
        as type: T.Type,
        base: Int
    ) throws -> (value: T, rest: Int) {
        var input = [Byte](utf8: text)[...]
        let parser = ASCII.Integer.Parser<Cursor, T>(radix: try #require(Radix(base: base)), sign: .optional)
        let value = try parser.parse(&input)
        return (value, input.count)
    }

    private func expectLimits<T: FixedWidthInteger>(_ type: T.Type, base: Int) throws {
        for limit in [T.min, T.max] {
            #expect(try parse(String(limit, radix: base), as: type, base: base).value == limit)
        }
        let above = String(UInt64(T.max.magnitude), radix: base) + "0"
        #expect(throws: ASCII.Integer.Error.overflow) { try parse(above, as: type, base: base) }
        if T.bitWidth < 64 {
            let next = String(Int64(T.max) + 1, radix: base)
            #expect(throws: ASCII.Integer.Error.overflow) { try parse(next, as: type, base: base) }
            if T.isSigned {
                let previous = String(Int64(T.min) - 1, radix: base)
                #expect(throws: ASCII.Integer.Error.overflow) { try parse(previous, as: type, base: base) }
            }
        }
    }

    extension `ASCII.Integer.Parser Tests` {

        @Test(arguments: 2...36)
        func `takes the largest digit of each base and stops before the next`(_ base: Int) throws {
            let largest = String(base - 1, radix: base)
            for text in [largest, largest.uppercased()] {
                #expect(try parse(text, as: Int.self, base: base).value == base - 1)
            }
            let beyond = base == 36 ? "{" : String(base, radix: 36)
            let result = try parse(largest + beyond, as: Int.self, base: base)
            #expect(result.value == base - 1 && result.rest == 1)
            #expect(throws: ASCII.Integer.Error.noDigits) { try parse(beyond, as: Int.self, base: base) }
        }

        @Test(arguments: [2, 7, 10, 16, 36])
        func `reads the limits of every integer width and overflows past them`(_ base: Int) throws {
            try expectLimits(Int8.self, base: base)
            try expectLimits(UInt8.self, base: base)
            try expectLimits(Int16.self, base: base)
            try expectLimits(UInt16.self, base: base)
            try expectLimits(Int32.self, base: base)
            try expectLimits(UInt32.self, base: base)
            try expectLimits(Int64.self, base: base)
            try expectLimits(UInt64.self, base: base)
            try expectLimits(Int.self, base: base)
            try expectLimits(UInt.self, base: base)
        }

        @Test
        func `reads the digits of the given alphabet`() throws {
            let radix = try Radix(digits: ["a", "b"])
            var input = [Byte](utf8: "bab0")[...]
            #expect(try ASCII.Integer.Parser<Cursor, Int>(radix: radix).parse(&input) == 5)
            #expect(input.count == 1)
        }

        @Test(arguments: [
            ("", ASCII.Integer.Error.noDigits), ("+", .noDigits), ("-", .invalidSign), ("-1", .invalidSign),
            ("256", .overflow), ("990", .overflow), ("+256", .overflow),
        ])
        func `a refused number leaves the input where it was`(text: String, error: ASCII.Integer.Error) throws {
            let bytes = [Byte](utf8: text)[...]
            var input = bytes
            let parser = ASCII.Integer.Parser<Cursor, UInt8>(radix: try #require(Radix(base: 10)), sign: .optional)
            #expect(throws: error) { try parser.parse(&input) }
            #expect(input == bytes)
        }

        @Test
        func `a byte outside ASCII ends the number`() throws {
            var input = [Byte(bitPattern: 0x37), Byte(bitPattern: 0xB2)][...]
            let parser = ASCII.Integer.Parser<Cursor, UInt8>(radix: try #require(Radix(base: 10)))
            #expect(try parser.parse(&input) == 7)
            #expect(input.count == 1)
        }

        @Test
        func `too few digits leave the input where it was`() throws {
            let bytes = [Byte](utf8: "12x")[...]
            var input = bytes
            let parser = ASCII.Integer.Parser<Cursor, Int>(radix: try #require(Radix(base: 10)), count: .exactly(3))
            #expect(throws: ASCII.Integer.Error.insufficientDigits) { try parser.parse(&input) }
            #expect(input == bytes)
        }

        @Test
        func `one digit of a large alphabet can be more than the integer holds`() throws {
            let digits = (0x100..<0x1C7).compactMap(Unicode.Scalar.init) + ["a"]
            let radix = try Radix(digits: digits)
            let bytes = [Byte](utf8: "a")[...]
            var narrow = bytes
            var wide = bytes
            #expect(throws: ASCII.Integer.Error.overflow) {
                try ASCII.Integer.Parser<Cursor, Int8>(radix: radix).parse(&narrow)
            }
            #expect(narrow == bytes)
            #expect(try ASCII.Integer.Parser<Cursor, Int>(radix: radix).parse(&wide) == 199)
        }
    }
#endif
