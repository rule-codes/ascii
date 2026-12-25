#if Parser
    import ASCII_Grammar
    import Parser
    import Testing

    enum `Parser.Identifier Tests` {}

    extension `Parser.Identifier Tests` {
        @Suite
        struct `ASCII.Identifier` {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }
    }

    extension `Parser.Identifier Tests`.`ASCII.Identifier`.Unit {
        @Test
        func `C matches simple identifier`() throws {
            let parser = ASCII.Identifier.C()
            var input = "hello world"[...].utf8

            let count = try parser.parse(&input)

            #expect(count == 5)
        }

        @Test
        func `C matches identifier with underscore`() throws {
            let parser = ASCII.Identifier.C()
            var input = "my_var = 1"[...].utf8

            let count = try parser.parse(&input)

            #expect(count == 6)
        }

        @Test
        func `C matches underscore-only identifier`() throws {
            let parser = ASCII.Identifier.C()
            var input = "_"[...].utf8

            let count = try parser.parse(&input)

            #expect(count == 1)
        }

        @Test
        func `C matches identifier with digits`() throws {
            let parser = ASCII.Identifier.C()
            var input = "x123"[...].utf8

            let count = try parser.parse(&input)

            #expect(count == 4)
        }
    }

    extension `Parser.Identifier Tests`.`ASCII.Identifier`.`Edge Case` {
        @Test
        func `C fails when starting with digit`() {
            let parser = ASCII.Identifier.C()
            var input = "123abc"[...].utf8

            #expect(throws: Parser.Match.Error.self) {
                try parser.parse(&input)
            }
        }

        @Test
        func `C fails on empty input`() {
            let parser = ASCII.Identifier.C()
            var input = ""[...].utf8

            #expect(throws: Parser.Match.Error.self) {
                try parser.parse(&input)
            }
        }
    }

    extension `Parser.Identifier Tests`.`ASCII.Identifier`.Unit {
        @Test
        func `Custom takes its start and continue characters from the caller`() throws {
            let parser = ASCII.Identifier.Custom(
                start: { $0 == UInt8(ascii: "$") },
                continue: { $0 == UInt8(ascii: "a") }
            )
            var input = "$aab"[...].utf8

            #expect(try parser.parse(&input) == 3)
            #expect(Substring(input) == "b")
            #expect(throws: Parser.Match.Error.self) {
                try parser.parse(&input)
            }
        }
    }
#endif
