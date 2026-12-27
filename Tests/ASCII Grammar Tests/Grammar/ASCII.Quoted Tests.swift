#if Parser
    import ASCII_Grammar
    import Parser
    import Testing

    enum `Parser.Quoted Tests` {}

    extension `Parser.Quoted Tests` {
        @Suite
        struct `ASCII.Quoted` {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
        }
    }

    extension `Parser.Quoted Tests`.`ASCII.Quoted`.Unit {
        @Test
        func `Double parses simple string`() throws {
            let parser = ASCII.Quoted.Double()
            var input = "\"hello\"rest"[...].utf8

            let result = try parser.parse(&input)

            #expect(result == "hello")
            #expect(input.first == UInt8(ascii: "r"))
        }

        @Test
        func `Double parses escape sequences`() throws {
            let parser = ASCII.Quoted.Double()
            var input = "\"a\\nb\""[...].utf8

            let result = try parser.parse(&input)

            #expect(result == "a\nb")
        }

        @Test
        func `Single parses literal content`() throws {
            let parser = ASCII.Quoted.Single()
            var input = "'hello'rest"[...].utf8

            let result = try parser.parse(&input)

            #expect(result == "hello")
            #expect(input.first == UInt8(ascii: "r"))
        }

        @Test
        func `Doubling parses escaped quote`() throws {
            let parser = ASCII.Quoted.Doubling()
            var input = "\"say \"\"hi\"\"\"rest"[...].utf8

            let result = try parser.parse(&input)

            #expect(result == "say \"hi\"")
        }
    }

    extension `Parser.Quoted Tests`.`ASCII.Quoted`.`Edge Case` {
        @Test
        func `Double fails on unclosed string`() {
            let parser = ASCII.Quoted.Double()
            var input = "\"unclosed"[...].utf8

            #expect(throws: ASCII.Quoted.Error.self) {
                try parser.parse(&input)
            }
        }

        @Test
        func `Double fails on missing open quote`() {
            let parser = ASCII.Quoted.Double()
            var input = "no quotes"[...].utf8

            #expect(throws: ASCII.Quoted.Error.self) {
                try parser.parse(&input)
            }
        }

        @Test
        func `Double parses empty string`() throws {
            let parser = ASCII.Quoted.Double()
            var input = "\"\""[...].utf8

            let result = try parser.parse(&input)

            #expect(result.isEmpty)
        }

        @Test
        func `Double reads every escape`() throws {
            var input = #""\\\"\n\r\t\0\b\f""#[...].utf8
            #expect(try ASCII.Quoted.Double().parse(&input) == "\\\"\n\r\t\0\u{8}\u{C}")
            #expect(input.isEmpty)
        }

        @Test(arguments: [
            (#""\x""#, ASCII.Quoted.Error.invalidEscape(sequence: #"\x"#)),
            (#""a\"#, ASCII.Quoted.Error.unterminatedString),
            ("\"a\nb\"", ASCII.Quoted.Error.unexpectedNewline),
            ("\"a\rb\"", ASCII.Quoted.Error.unexpectedNewline),
        ])
        func `Double names what is wrong`(text: String, error: ASCII.Quoted.Error) {
            var input = text[...].utf8
            #expect(throws: error) { try ASCII.Quoted.Double().parse(&input) }
        }

        @Test(arguments: [
            ("a", ASCII.Quoted.Error.missingOpenQuote),
            ("'a", ASCII.Quoted.Error.unterminatedString),
            ("'a\nb'", ASCII.Quoted.Error.unexpectedNewline),
            ("'a\rb'", ASCII.Quoted.Error.unexpectedNewline),
        ])
        func `Single names what is wrong`(text: String, error: ASCII.Quoted.Error) {
            var input = text[...].utf8
            #expect(throws: error) { try ASCII.Quoted.Single().parse(&input) }
        }

        @Test(arguments: [
            ("a", ASCII.Quoted.Error.missingOpenQuote),
            ("\"a\"\"", ASCII.Quoted.Error.unterminatedString),
        ])
        func `Doubling names what is wrong`(text: String, error: ASCII.Quoted.Error) {
            var input = text[...].utf8
            #expect(throws: error) { try ASCII.Quoted.Doubling().parse(&input) }
        }

        @Test
        func `a multiline string keeps its line endings`() throws {
            var double = "\"a\r\nb\""[...].utf8
            var single = "'a\r\nb'"[...].utf8
            #expect(try ASCII.Quoted.Double(multiline: true).parse(&double) == "a\r\nb")
            #expect(try ASCII.Quoted.Single(multiline: true).parse(&single) == "a\r\nb")
        }
    }
#endif
